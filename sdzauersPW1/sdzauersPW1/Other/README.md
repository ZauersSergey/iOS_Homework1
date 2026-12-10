#  1. What issues prevent us from using storyboards in real projects?
Сложно решать конфликты
#  2. What do translatesAutoresizingMaskIntoConstraints = false and view.addSubview(title) do?
Первая - отключает автоматическое создание констреинтов на основе размеров и положения UIView. Используется чтобы мы сами могли задать констреинты.
Вторая - добавляет title на экран.
#  3. What is safe area layout guide?
Safe Area - это область экрана, в которой содержимое не перекрывается системными элементами интерфейса
Layout Guide - это область внутри UIView, относительно которой можно задавать констреинты.

#  4. What is [weak self], and why is it important?
[weak self] - это захват self по слабой ссылке в кложурах, чтобы не было утечек памяти.
Используется для предотвращения retain cycle, когда кложура сильно удерживает объект, который удерживает саму кложуру.
В остальных случаях использовать [weak self] необязательно, потому что не будет retain cycle.

#  5. What does clipsToBounds mean?
clipsToBounds - это свойство UIView, которое определяет, будут ли обрезаться дочерние элементы, выходящие за границы родительского View.

#  6. What is the valueChanged type? What are Void and Double?
valueChanged - optional closure. Он принимает Double, а возвращает Void.



