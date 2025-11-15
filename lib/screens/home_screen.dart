import 'package:flutter/material.dart';
import 'package:habit_tracker/utils/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int cards = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: ListView(
          children: <Widget>[
            //Card Appbar
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hallo, Guest'),
                  Text('75 Oktobe 2277'),
                  SizedBox(height: 16),
                  Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Yogyakarta',
                                style: TextStyle(fontSize: 18),
                              ),
                              Text('23', style: TextStyle(fontSize: 64)),
                              Text('Cerah', style: TextStyle(fontSize: 18)),
                            ],
                          ),
                          Container(
                            width: 120,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('Progres Hari ini'),
                              Text('56%', style: TextStyle(fontSize: 42)),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('Selesai'),
                              Text('2/5', style: TextStyle(fontSize: 32)),
                            ],
                          ),
                          Icon(Icons.star),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Kebiasaan Hari ini'),
                      Container(
                        height: 36,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => SingleChildScrollView(
                                  child: DefaultTabController(
                                    length: 2,
                                    child: Dialog(
                                      child: Container(
                                        height: 700,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Colors.lightGreen,
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            //Title Card
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 16,
                                                bottom: 4,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  'Tambah Kebiasaan Baru',
                                                  style: AppStyles.headline1,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              height: 40,
                                              margin: EdgeInsets.symmetric(
                                                horizontal: 24,
                                                vertical: 4,
                                              ),
                                              padding: EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                              ),
                                              child: TabBar(
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                dividerColor:
                                                    Colors.transparent,
                                                indicatorSize:
                                                    TabBarIndicatorSize.tab,
                                                labelColor: Colors.amber,
                                                indicator: BoxDecoration(
                                                  color: Colors.grey,
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                                indicatorColor:
                                                    Colors.transparent,
                                                unselectedLabelColor:
                                                    Colors.amber.shade200,
                                                tabs: [
                                                  Tab(text: 'Template'),
                                                  Tab(text: 'Custom'),
                                                ],
                                              ),
                                            ),

                                            //Body Card
                                            Expanded(
                                              child: TabBarView(
                                                children: [
                                                  // Tab 1
                                                  ContentTabOne(addCard: cards),

                                                  //Tab2
                                                  ContentTabTwo(),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            child: Text('+ Tambah'),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  ...List.generate(cards, (index) {
                    return ExpandedCard(index: index);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContentTabOne extends StatefulWidget {
  const ContentTabOne({super.key, required this.addCard});

  final int addCard;

  @override
  State<ContentTabOne> createState() => _ContentTabOneState();
}

class _ContentTabOneState extends State<ContentTabOne> {
  int _selectedIndex = 0;
  late int card = widget.addCard;

  final List<String> _gridNames = [
    'Air ',
    'Makan ',
    'Tidur ',
    'Olahraga ',
    'Belajar ',
    'Kerja ',
  ];

  final List<Widget> _detailContents = [
    const Text(
      'Detail tentang Air (Minum 8 gelas sehari)',
      style: TextStyle(color: Colors.white),
    ),
    const Text(
      'Detail tentang Makanan (Pola makan sehat)',
      style: TextStyle(color: Colors.white),
    ),
    const Text(
      'Detail tentang Tidur (Tidur cukup 8 jam)',
      style: TextStyle(color: Colors.white),
    ),
    const Text(
      'Detail tentang Olahraga (Jalan kaki 30 menit)',
      style: TextStyle(color: Colors.white),
    ),
    const Text(
      'Detail tentang Belajar (1 jam fokus setiap hari)',
      style: TextStyle(color: Colors.white),
    ),
    const Text(
      'Detail tentang Kerja (Kerja lebih efisien)',
      style: TextStyle(color: Colors.white),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, left: 15, right: 15, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pilih Template Kebiasaan', style: AppStyles.subtitle),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: GridView.builder(
                itemCount: 6,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.8,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _selectedIndex == index
                            ? Colors.blue.shade100
                            : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(_gridNames[index]),
                    ),
                  );
                },
              ),
            ),
          ),

          //Content
          Container(
            height: 180,
            width: double.infinity,
            margin: EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Text(
                  _gridNames[_selectedIndex],
                  style: TextStyle(fontSize: 18),
                ),
                SizedBox(height: 8),
                _detailContents[_selectedIndex],
              ],
            ),
          ),
          //Button
          InkWell(
            onTap: () {
              setState(() {
                card += 1;
                Navigator.pop(context);
              });
            },
            child: Container(
              height: 32,
              width: double.infinity,
              margin: EdgeInsets.only(top: 10, bottom: 3),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('Add', style: AppStyles.buttonTextDark),
              ),
            ),
          ),
          InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 32,
              width: double.infinity,
              margin: EdgeInsets.symmetric(vertical: 3),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('out', style: AppStyles.buttonTextLight),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ContentTabTwo extends StatefulWidget {
  ContentTabTwo({super.key});

  @override
  State<ContentTabTwo> createState() => _ContentTabTwoState();
}

class _ContentTabTwoState extends State<ContentTabTwo> {
  int _selectedIndexIcon = 0;
  int _selectedIndexColor = 0;
  late TextEditingController _textEditCtrlName = TextEditingController();
  late TextEditingController _textEditCtrlTarget = TextEditingController();
  late TextEditingController _textEditCtrlUnit = TextEditingController();
  String _prevName = '';
  String _prevTarget = '';
  String _prevUnit = '';
  final OutlineInputBorder _styleBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: Colors.transparent, width: 0),
  );

  final List<Widget> _gridIcons = [
    Icon(Icons.water_drop_outlined),
    Icon(Icons.auto_awesome),
    Icon(Icons.tablet_android_outlined),
    Icon(Icons.coffee_outlined),
    Icon(Icons.favorite_border),
    Icon(Icons.psychology_outlined),
    Icon(Icons.nights_stay_outlined),
    Icon(Icons.apple),
    Icon(Icons.directions_bike_outlined),
    Icon(Icons.music_note_outlined),
    Icon(Icons.camera_alt_outlined),
    Icon(Icons.edit_outlined),
    Icon(Icons.sports_esports_outlined),
    Icon(Icons.sentiment_satisfied_alt),
    Icon(Icons.eco_outlined),
    Icon(Icons.lightbulb_outline),
  ];

  final List<Color> _gridColors = [
    Color(0xFF42A5F5),
    Color(0xFFF44336),
    Color(0xFF7E57C2),
    Color(0xFF00BCD4),
    Color(0xFFFFC107),
    Color(0xFFE91E63),
    Color(0xFF00BCD4),
    Color(0xFF7986CB),
    Color(0xFF5f80b2),
    Color(0xFF3ac0b7),
  ];

  @override
  void initState() {
    super.initState();
    _textEditCtrlName = TextEditingController(text: _prevName);
    _textEditCtrlTarget = TextEditingController(text: _prevTarget);
    _textEditCtrlUnit = TextEditingController(text: _prevUnit);

    _textEditCtrlName.addListener(_updatePrev);
    _textEditCtrlTarget.addListener(_updatePrev);
    _textEditCtrlUnit.addListener(_updatePrev);
  }

  void _updatePrev() {
    setState(() {
      _prevName = _textEditCtrlName.text;
      _prevTarget = _textEditCtrlTarget.text;
      _prevUnit = _textEditCtrlUnit.text;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _textEditCtrlName.removeListener(_updatePrev);
    _textEditCtrlTarget.removeListener(_updatePrev);
    _textEditCtrlUnit.removeListener(_updatePrev);
    _textEditCtrlName.dispose();
    _textEditCtrlTarget.dispose();
    _textEditCtrlUnit.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nama Kebiasaan', style: AppStyles.subtitle),
          TextField(
            maxLines: 1,
            keyboardType: TextInputType.text,
            controller: _textEditCtrlName,
            decoration: InputDecoration(
              filled: true,
              hint: Text('Contoh: Belajar Bahasa'),
              fillColor: Colors.grey.shade200,
              focusedBorder: _styleBorder,
              border: _styleBorder,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 8,
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Target/Hari', style: AppStyles.subtitle),
                    TextField(
                      maxLines: 1,
                      keyboardType: TextInputType.number,
                      controller: _textEditCtrlTarget,
                      decoration: InputDecoration(
                        filled: true,
                        hint: Text('30'),
                        fillColor: Colors.grey.shade200,
                        focusedBorder: _styleBorder,
                        border: _styleBorder,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Satuan', style: AppStyles.subtitle),
                    TextField(
                      maxLines: 1,
                      keyboardType: TextInputType.text,
                      controller: _textEditCtrlUnit,
                      decoration: InputDecoration(
                        filled: true,
                        hint: Text('Menit'),
                        fillColor: Colors.grey.shade200,
                        focusedBorder: _styleBorder,
                        border: _styleBorder,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          //Icons
          Text('Pilih Icon', style: AppStyles.subtitle),
          Expanded(
            child: GridView.builder(
              itemCount: 16,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.7,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedIndexIcon = index;
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _selectedIndexIcon == index
                          ? Colors.blue.shade300
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        width: 1,
                        color: _selectedIndexIcon == index
                            ? Colors.blue
                            : Colors.transparent,
                      ),
                    ),
                    child: _gridIcons[index],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 8),
          //Colors
          Text('Pilih Warna', style: AppStyles.subtitle),
          Container(
            height: 80,
            child: GridView.builder(
              itemCount: 10,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 7,
                mainAxisSpacing: 7,
                childAspectRatio: 1.5,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedIndexColor = index;
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _gridColors[index],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        width: 1,
                        color: _selectedIndexColor == index
                            ? Colors.black
                            : Colors.transparent,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 6),
          Container(
            height: 100,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Preview', style: AppStyles.caption),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _gridColors[_selectedIndexColor],
                        ),
                        child: _gridIcons[_selectedIndexIcon],
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _prevName.isEmpty
                                ? 'Nama Kebiasaan'
                                : _textEditCtrlName.text,
                            style: AppStyles.subtitle,
                          ),
                          Row(
                            children: [
                              Text(
                                _prevTarget.isEmpty
                                    ? '5'
                                    : 'Target: ${_textEditCtrlTarget.text}',
                                style: AppStyles.caption,
                              ),
                              SizedBox(width: 1),
                              Text('/'),
                              SizedBox(width: 1),
                              Text(
                                _prevUnit.isEmpty
                                    ? 'Hari'
                                    : _textEditCtrlUnit.text,
                                style: AppStyles.caption,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          //Button
          InkWell(
            onTap: () {
              // setState(() {
              //   card += 1;
              //   Navigator.pop(context);
              // });
            },
            child: Container(
              height: 32,
              width: double.infinity,
              margin: EdgeInsets.only(top: 10, bottom: 3),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('Add', style: AppStyles.buttonTextDark),
              ),
            ),
          ),
          InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 32,
              width: double.infinity,
              margin: EdgeInsets.symmetric(vertical: 3),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('out', style: AppStyles.buttonTextLight),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Card Item Habit
class ExpandedCard extends StatefulWidget {
  final int index;

  const ExpandedCard({super.key, required this.index});

  @override
  State<ExpandedCard> createState() => _ExpandedCardState();
}

class _ExpandedCardState extends State<ExpandedCard> {
  int numProgress = 0;
  int numCompleted = 6;
  bool _isExpanded = false;
  bool _isProgressDone = false;
  double _initialHeight = 180;
  double _expandedHeight = 230;
  @override
  Widget build(BuildContext context) {
    double progressValue = numProgress / numCompleted;
    if (numProgress >= numCompleted) _isProgressDone = true;

    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 100),
        curve: Curves.linear,
        height: _isExpanded ? _expandedHeight : _initialHeight,
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: _isExpanded ? Colors.amber : Colors.amber.shade200,
          borderRadius: BorderRadius.circular(15),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.tealAccent,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(Icons.wallet),
                          ),
                          SizedBox(width: 5),
                          Column(children: [Text('Bayar'), Text('5 Days')]),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            numProgress += 1;
                          });
                        },
                        child: Container(
                          width: 60,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.brown,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: _isProgressDone
                                ? Text('Selesai')
                                : Text('+ 1'),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Container(
                    height: 50,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.tealAccent.shade100,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.wallet_membership_outlined),
                        Text('Uang anda sudah ke pakai sebesar 100.000'),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Progress anda hari ini'),
                      Text('$numProgress/$numCompleted'),
                    ],
                  ),
                  LinearProgressIndicator(
                    value: progressValue,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                    backgroundColor: Colors.grey.shade200,
                  ),
                ],
              ),
              //Hidden Card
              if (_isExpanded)
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('data'),
                        Container(
                          width: 30,
                          color: Colors.pink,
                          child: Text('+'),
                        ),
                      ],
                    ),
                    Text('data'),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
