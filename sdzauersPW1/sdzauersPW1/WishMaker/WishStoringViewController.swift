//
//  WishStoringViewController.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 25.12.2026.
//

import UIKit

final class WishStoringViewController: UIViewController {
    private enum Constants {
        static let navigationTitle: String = "You wishes"
        static let wishesKey: String = "SavedWishes"
        static let shareText: String = "Share"
        static let editText: String = "Edit"
        static let removeText: String = "Remove"
        static let tableCornerRadius: CGFloat = 16
        static let tableOffset: CGFloat = 16
        static let numberOfSections: Int = 2
    }
    
    private let defaults = UserDefaults.standard
    private let table: UITableView = UITableView(frame: .zero).forAutoLayout()
    
    private lazy var wishArray: [Wish] = {
        guard let data = defaults.data(forKey: Constants.wishesKey),
              let wishes = try? JSONDecoder().decode([Wish].self, from: data) else {
            return []
        }

        return wishes
    }() {
        willSet {
            guard let data = try? JSONEncoder().encode(newValue) else {
                return
            }

            defaults.set(data, forKey: Constants.wishesKey)
        }
    }
    
    private var beginEditing: ((Wish) -> ())?
    
    override func viewDidLoad() {
        view.backgroundColor = .systemGray6
        
        configure()
    }
    
    private func configure() {
        navigationItem.title = Constants.navigationTitle
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            systemItem: .close,
            primaryAction: UIAction { [weak self] _ in
                self?.dismiss(animated: true)
            }
        )
        
        configureTable()
    }
    
    private func configureTable() {
        view.addSubview(table)
        
        table.backgroundColor = .systemGray6
        table.separatorStyle = .singleLine
        table.delegate = self
        table.dataSource = self
        table.register(AddWishCell.self, forCellReuseIdentifier: AddWishCell.reuseId)
        table.register(WrittenWishCell.self, forCellReuseIdentifier: WrittenWishCell.reuseId)
        table.layer.cornerRadius = Constants.tableCornerRadius
        
        NSLayoutConstraint.activate([
            table.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Constants.tableOffset),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.tableOffset),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.tableOffset),
            table.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Constants.tableOffset)
        ])
    }
    
    private func addWish(_ newWish: String) {
        let wish = Wish(
            id: UUID().uuidString,
            text: newWish
        )
        
        wishArray.append(wish)
        table.reloadData()
    }
    
    private func editWish(wishId: String, newWish: String) {
        guard let index = wishArray.firstIndex(where: { $0.id == wishId }) else { return }
        
        let wish = Wish(
            id: wishId,
            text: newWish
        )
        
        wishArray[index] = wish
        table.reloadData()
    }
    
    private func deleteWish(_ indexPath: IndexPath) {
        wishArray.remove(at: indexPath.item)
        table.deleteRows(at: [indexPath], with: .automatic)
    }
    
    private func shareWish(_ wish: Wish) {
        let activityViewController = UIActivityViewController(
            activityItems: [wish.text],
            applicationActivities: nil
        )
        
        present(activityViewController, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension WishStoringViewController: UITableViewDataSource {
    public func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        switch section {
        case 0: 1
        default: wishArray.count
        }
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: AddWishCell.reuseId,
                for: indexPath
            )
            
            guard let addWishCell = cell as? AddWishCell else { return cell }
            
            addWishCell.addWish = { [weak self] newWish in
                guard let self else { return }
                
                addWish(newWish)
            }
            
            addWishCell.editWish = { [weak self] wishId, newWish in
                guard let self else { return }
                
                editWish(wishId: wishId, newWish: newWish)
            }
            
            beginEditing = { [weak addWishCell] wishToEdit in
                guard let addWishCell else { return }
                
                addWishCell.beginEditing(wishToEdit)
            }
            
            return addWishCell
        default:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: WrittenWishCell.reuseId,
                for: indexPath
            )
            
            guard let wishCell = cell as? WrittenWishCell else { return cell }
            
            wishCell.configure(with: wishArray[indexPath.row].text)
            
            return wishCell
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        Constants.numberOfSections
    }
}

// MARK: - UITableViewDelegate
extension WishStoringViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        guard indexPath.section != .zero else { return UISwipeActionsConfiguration(actions: []) }
        
        let share = UIContextualAction(style: .normal, title: Constants.shareText) { [weak self] _, _, completion in
            guard let self else {
                completion(false)
                return
            }
            
            shareWish(wishArray[indexPath.item])
            
            completion(true)
        }
        
        let edit = UIContextualAction(style: .normal, title: Constants.editText) { [weak self] _, _, completion in
            guard let self else {
                completion(false)
                return
            }
            
            beginEditing?(wishArray[indexPath.item])
            
            completion(true)
        }
        
        let remove = UIContextualAction(style: .destructive, title: Constants.removeText) { [weak self] _, _, completion in
            guard let self else {
                completion(false)
                return
            }
            
            deleteWish(indexPath)
            
            completion(true)
        }
        
        share.image = UIImage(systemName: "paperplane")
        share.backgroundColor = .systemIndigo
        
        edit.image = UIImage(systemName: "pencil")
        edit.backgroundColor = .systemYellow
        
        remove.image = UIImage(systemName: "trash")
        
        return UISwipeActionsConfiguration(actions: [remove, edit, share])
    }
}
