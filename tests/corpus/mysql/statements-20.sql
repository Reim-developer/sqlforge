-- MySQL regression corpus shard.
-- Statements extracted from the MySQL 9.7.4.1
-- mysql-test suite by tools/extract_mysql_test.py.
-- GPL; see the mysql-server source distribution
-- for the license text.
-- Every statement here agrees with the MySQL
-- 9.7.4.1 oracle verdict (both accept with
-- round-trip, or both reject). Known gaps live in
-- full_harvest.sql and tools/mysql_known_gaps.txt.
--#
-- source: t/regular_expressions_func.test:617
select regexp_like('a\nb\n','a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:618
select regexp_like('a\nb\n','a\\z')  ;
--#
-- source: t/regular_expressions_func.test:619
select regexp_like('a\nb\n','a$')  ;
--#
-- source: t/regular_expressions_func.test:620
select regexp_like('b\na\n','a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:621
select regexp_like('b\na\n','a\\z')  ;
--#
-- source: t/regular_expressions_func.test:622
select regexp_like('b\na\n','a$')  ;
--#
-- source: t/regular_expressions_func.test:623
select regexp_like('b\na','a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:624
select regexp_like('b\na','a\\z')  ;
--#
-- source: t/regular_expressions_func.test:625
select regexp_like('b\na','a$')  ;
--#
-- source: t/regular_expressions_func.test:626
select regexp_like('a\nb\n','(?m)a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:627
select regexp_like('a\nb\n','(?m)a\\z')  ;
--#
-- source: t/regular_expressions_func.test:628
select regexp_like('a\nb\n','(?m)a$')  ;
--#
-- source: t/regular_expressions_func.test:629
select regexp_like('b\na\n','(?m)a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:630
select regexp_like('b\na\n','(?m)a\\z')  ;
--#
-- source: t/regular_expressions_func.test:631
select regexp_like('b\na\n','(?m)a$')  ;
--#
-- source: t/regular_expressions_func.test:632
select regexp_like('b\na','(?m)a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:633
select regexp_like('b\na','(?m)a\\z')  ;
--#
-- source: t/regular_expressions_func.test:634
select regexp_like('b\na','(?m)a$')  ;
--#
-- source: t/regular_expressions_func.test:635
select regexp_like('aa\nb\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:636
select regexp_like('aa\nb\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:637
select regexp_like('aa\nb\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:638
select regexp_like('b\naa\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:639
select regexp_like('b\naa\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:640
select regexp_like('b\naa\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:641
select regexp_like('b\naa','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:642
select regexp_like('b\naa','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:643
select regexp_like('b\naa','aa$')  ;
--#
-- source: t/regular_expressions_func.test:644
select regexp_like('aa\nb\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:645
select regexp_like('aa\nb\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:646
select regexp_like('aa\nb\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:647
select regexp_like('b\naa\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:648
select regexp_like('b\naa\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:649
select regexp_like('b\naa\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:650
select regexp_like('b\naa','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:651
select regexp_like('b\naa','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:652
select regexp_like('b\naa','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:653
select regexp_like('ac\nb\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:654
select regexp_like('ac\nb\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:655
select regexp_like('ac\nb\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:656
select regexp_like('b\nac\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:657
select regexp_like('b\nac\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:658
select regexp_like('b\nac\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:659
select regexp_like('b\nac','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:660
select regexp_like('b\nac','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:661
select regexp_like('b\nac','aa$')  ;
--#
-- source: t/regular_expressions_func.test:662
select regexp_like('ac\nb\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:663
select regexp_like('ac\nb\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:664
select regexp_like('ac\nb\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:665
select regexp_like('b\nac\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:666
select regexp_like('b\nac\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:667
select regexp_like('b\nac\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:668
select regexp_like('b\nac','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:669
select regexp_like('b\nac','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:670
select regexp_like('b\nac','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:671
select regexp_like('ca\nb\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:672
select regexp_like('ca\nb\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:673
select regexp_like('ca\nb\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:674
select regexp_like('b\nca\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:675
select regexp_like('b\nca\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:676
select regexp_like('b\nca\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:677
select regexp_like('b\nca','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:678
select regexp_like('b\nca','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:679
select regexp_like('b\nca','aa$')  ;
--#
-- source: t/regular_expressions_func.test:680
select regexp_like('ca\nb\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:681
select regexp_like('ca\nb\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:682
select regexp_like('ca\nb\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:683
select regexp_like('b\nca\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:684
select regexp_like('b\nca\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:685
select regexp_like('b\nca\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:686
select regexp_like('b\nca','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:687
select regexp_like('b\nca','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:688
select regexp_like('b\nca','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:689
select regexp_like('ab\nb\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:690
select regexp_like('ab\nb\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:691
select regexp_like('ab\nb\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:692
select regexp_like('b\nab\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:693
select regexp_like('b\nab\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:694
select regexp_like('b\nab\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:695
select regexp_like('b\nab','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:696
select regexp_like('b\nab','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:697
select regexp_like('b\nab','ab$')  ;
--#
-- source: t/regular_expressions_func.test:698
select regexp_like('ab\nb\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:699
select regexp_like('ab\nb\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:700
select regexp_like('ab\nb\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:701
select regexp_like('b\nab\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:702
select regexp_like('b\nab\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:703
select regexp_like('b\nab\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:704
select regexp_like('b\nab','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:705
select regexp_like('b\nab','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:706
select regexp_like('b\nab','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:707
select regexp_like('ac\nb\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:708
select regexp_like('ac\nb\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:709
select regexp_like('ac\nb\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:710
select regexp_like('b\nac\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:711
select regexp_like('b\nac\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:712
select regexp_like('b\nac\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:713
select regexp_like('b\nac','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:714
select regexp_like('b\nac','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:715
select regexp_like('b\nac','ab$')  ;
--#
-- source: t/regular_expressions_func.test:716
select regexp_like('ac\nb\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:717
select regexp_like('ac\nb\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:718
select regexp_like('ac\nb\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:719
select regexp_like('b\nac\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:720
select regexp_like('b\nac\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:721
select regexp_like('b\nac\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:722
select regexp_like('b\nac','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:723
select regexp_like('b\nac','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:724
select regexp_like('b\nac','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:725
select regexp_like('ca\nb\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:726
select regexp_like('ca\nb\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:727
select regexp_like('ca\nb\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:728
select regexp_like('b\nca\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:729
select regexp_like('b\nca\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:730
select regexp_like('b\nca\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:731
select regexp_like('b\nca','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:732
select regexp_like('b\nca','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:733
select regexp_like('b\nca','ab$')  ;
--#
-- source: t/regular_expressions_func.test:734
select regexp_like('ca\nb\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:735
select regexp_like('ca\nb\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:736
select regexp_like('ca\nb\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:737
select regexp_like('b\nca\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:738
select regexp_like('b\nca\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:739
select regexp_like('b\nca\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:740
select regexp_like('b\nca','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:741
select regexp_like('b\nca','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:742
select regexp_like('b\nca','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:743
select regexp_like('abb\nb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:744
select regexp_like('abb\nb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:745
select regexp_like('abb\nb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:746
select regexp_like('b\nabb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:747
select regexp_like('b\nabb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:748
select regexp_like('b\nabb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:749
select regexp_like('b\nabb','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:750
select regexp_like('b\nabb','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:751
select regexp_like('b\nabb','abb$')  ;
--#
-- source: t/regular_expressions_func.test:752
select regexp_like('abb\nb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:753
select regexp_like('abb\nb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:754
select regexp_like('abb\nb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:755
select regexp_like('b\nabb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:756
select regexp_like('b\nabb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:757
select regexp_like('b\nabb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:758
select regexp_like('b\nabb','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:759
select regexp_like('b\nabb','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:760
select regexp_like('b\nabb','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:761
select regexp_like('ac\nb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:762
select regexp_like('ac\nb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:763
select regexp_like('ac\nb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:764
select regexp_like('b\nac\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:765
select regexp_like('b\nac\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:766
select regexp_like('b\nac\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:767
select regexp_like('b\nac','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:768
select regexp_like('b\nac','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:769
select regexp_like('b\nac','abb$')  ;
--#
-- source: t/regular_expressions_func.test:770
select regexp_like('ac\nb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:771
select regexp_like('ac\nb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:772
select regexp_like('ac\nb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:773
select regexp_like('b\nac\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:774
select regexp_like('b\nac\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:775
select regexp_like('b\nac\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:776
select regexp_like('b\nac','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:777
select regexp_like('b\nac','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:778
select regexp_like('b\nac','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:779
select regexp_like('ca\nb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:780
select regexp_like('ca\nb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:781
select regexp_like('ca\nb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:782
select regexp_like('b\nca\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:783
select regexp_like('b\nca\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:784
select regexp_like('b\nca\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:785
select regexp_like('b\nca','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:786
select regexp_like('b\nca','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:787
select regexp_like('b\nca','abb$')  ;
--#
-- source: t/regular_expressions_func.test:788
select regexp_like('ca\nb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:789
select regexp_like('ca\nb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:790
select regexp_like('ca\nb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:791
select regexp_like('b\nca\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:792
select regexp_like('b\nca\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:793
select regexp_like('b\nca\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:794
select regexp_like('b\nca','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:795
select regexp_like('b\nca','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:796
select regexp_like('b\nca','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:797
select regexp_like('ca','(^|x)(c)')  ;
--#
-- source: t/regular_expressions_func.test:798
select regexp_like('x','a*abc?xyz+pqr{3}ab{2,}xy{4,5}pq{0,6}AB{0,}zz')  ;
--#
-- source: t/regular_expressions_func.test:801
select regexp_like('yabz','a(?{$a=2;$b=3;($b)=$a})b')  ;
--#
-- source: t/regular_expressions_func.test:802
select regexp_like('_I(round(xs * sz),1)','round\\(((?>[^()]+))\\)')  ;
--#
-- source: t/regular_expressions_func.test:803
select regexp_like('x ','(?x)((?x:.) )')  ;
--#
-- source: t/regular_expressions_func.test:804
select regexp_like('x ','(?x)((?-x:.) )')  ;
--#
-- source: t/regular_expressions_func.test:805
select regexp_like('foo.bart','foo.bart')  ;
--#
-- source: t/regular_expressions_func.test:806
select regexp_like('abcd\ndxxx','(?m)^d[x][x][x]')  ;
--#
-- source: t/regular_expressions_func.test:807
select regexp_like('xxxtt','tt+$')  ;
--#
-- source: t/regular_expressions_func.test:808
select regexp_like('za-9z','([a\\-\\d]+)')  ;
--#
-- source: t/regular_expressions_func.test:809
select regexp_like('a0-za','([\\d-z]+)')  ;
--#
-- source: t/regular_expressions_func.test:810
select regexp_like('a0- z','([\\d-\\s]+)')  ;
--#
-- source: t/regular_expressions_func.test:811
select regexp_like('za-9z','([a-[:digit:]]+)')  ;
--#
-- source: t/regular_expressions_func.test:812
select regexp_like('=0-z=','([[:digit:]-z]+)')  ;
--#
-- source: t/regular_expressions_func.test:813
select regexp_like('=0-z=','([[:digit:]-[:alpha:]]+)')  ;
--#
-- source: t/regular_expressions_func.test:814
select regexp_like('aaaXbX','\\GX.*X')  ;
--#
-- source: t/regular_expressions_func.test:815
select regexp_like('3.1415926','(\\d+\\.\\d+)')  ;
--#
-- source: t/regular_expressions_func.test:816
select regexp_like('have a web browser','(\\ba.{0,10}br)')  ;
--#
-- source: t/regular_expressions_func.test:817
select regexp_like('Changes','(?i)\\.c(pp|xx|c)?$')  ;
--#
-- source: t/regular_expressions_func.test:818
select regexp_like('IO.c','(?i)\\.c(pp|xx|c)?$')  ;
--#
-- source: t/regular_expressions_func.test:819
select regexp_like('IO.c','(?i)(\\.c(pp|xx|c)?$)')  ;
--#
-- source: t/regular_expressions_func.test:820
select regexp_like('C:/','^([a-z]:)')  ;
--#
-- source: t/regular_expressions_func.test:821
select regexp_like('\nx aa','(?m)^\\S\\s+aa$')  ;
--#
-- source: t/regular_expressions_func.test:822
select regexp_like('ab','(^|a)b')  ;
--#
-- source: t/regular_expressions_func.test:823
select regexp_like('abac','^([ab]*?)(b)?(c)$')  ;
--#
-- source: t/regular_expressions_func.test:824
select regexp_like('abcab','(\\w)?(abc)\\1b')  ;
--#
-- source: t/regular_expressions_func.test:825
select regexp_like('a,b,c','^(?:.,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:826
select regexp_like('a,b,c','^(.,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:827
select regexp_like('a,b,c','^(?:[^,]*,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:828
select regexp_like('a,b,c','^([^,]*,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:829
select regexp_like('aaa,b,c,d','^([^,]*,){3}d')  ;
--#
-- source: t/regular_expressions_func.test:830
select regexp_like('aaa,b,c,d','^([^,]*,){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:831
select regexp_like('aaa,b,c,d','^([^,]*,){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:832
select regexp_like('aaa,b,c,d','^([^,]{1,3},){3}d')  ;
--#
-- source: t/regular_expressions_func.test:833
select regexp_like('aaa,b,c,d','^([^,]{1,3},){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:834
select regexp_like('aaa,b,c,d','^([^,]{1,3},){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:835
select regexp_like('aaa,b,c,d','^([^,]{1,},){3}d')  ;
--#
-- source: t/regular_expressions_func.test:836
select regexp_like('aaa,b,c,d','^([^,]{1,},){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:837
select regexp_like('aaa,b,c,d','^([^,]{1,},){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:838
select regexp_like('aaa,b,c,d','^([^,]{0,3},){3}d')  ;
--#
-- source: t/regular_expressions_func.test:839
select regexp_like('aaa,b,c,d','^([^,]{0,3},){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:840
select regexp_like('aaa,b,c,d','^([^,]{0,3},){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:841
select regexp_like('','(?i)')  ;
--#
-- source: t/regular_expressions_func.test:842
select regexp_like('a\nxb\n','(?m)(?!\\A)x')  ;
--#
-- source: t/regular_expressions_func.test:843
select regexp_like('aba','^(a(b)?)+$')  ;
--#
-- source: t/regular_expressions_func.test:844
select regexp_like('123\nabcabcabcabc\n','(?m)^.{9}abc.*\n')  ;
--#
-- source: t/regular_expressions_func.test:845
select regexp_like('a','^(a)?a$')  ;
--#
-- source: t/regular_expressions_func.test:848
select regexp_like('a','^(a)?(?(1)a|b)+$')  ;
--#
-- source: t/regular_expressions_func.test:849
select regexp_like('aaaaaa','^(a\\1?)(a\\1?)(a\\2?)(a\\3?)$')  ;
--#
-- source: t/regular_expressions_func.test:850
select regexp_like('aaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:851
select regexp_like('x1','^(0+)?(?:x(1))?')  ;
--#
-- source: t/regular_expressions_func.test:852
select regexp_like('012cxx0190','^([0-9a-fA-F]+)(?:x([0-9a-fA-F]+)?)(?:x([0-9a-fA-F]+))?')  ;
--#
-- source: t/regular_expressions_func.test:853
select regexp_like('bbbac','^(b+?|a){1,2}c')  ;
--#
-- source: t/regular_expressions_func.test:854
select regexp_like('bbbbac','^(b+?|a){1,2}c')  ;
--#
-- source: t/regular_expressions_func.test:855
select regexp_like('cd. (A. Tw)','\\((\\w\\. \\w+)\\)')  ;
--#
-- source: t/regular_expressions_func.test:856
select regexp_like('aaaacccc','((?:aaaa|bbbb)cccc)?')  ;
--#
-- source: t/regular_expressions_func.test:857
select regexp_like('bbbbcccc','((?:aaaa|bbbb)cccc)?')  ;
--#
-- source: t/regular_expressions_func.test:858
select regexp_like('a','(a)?(a)+')  ;
--#
-- source: t/regular_expressions_func.test:859
select regexp_like('ab','(ab)?(ab)+')  ;
--#
-- source: t/regular_expressions_func.test:860
select regexp_like('abc','(abc)?(abc)+')  ;
--#
-- source: t/regular_expressions_func.test:861
select regexp_like('a\nb\n','(?m)b\\s^')  ;
--#
-- source: t/regular_expressions_func.test:862
select regexp_like('a','\\ba')  ;
--#
-- source: t/regular_expressions_func.test:865
select regexp_like('ab','^(a(??{"(?!)"})|(a)(?{1}))b')  ;
--#
-- source: t/regular_expressions_func.test:866
select regexp_like('AbCd','ab(?i)cd')  ;
--#
-- source: t/regular_expressions_func.test:867
select regexp_like('abCd','ab(?i)cd')  ;
--#
-- source: t/regular_expressions_func.test:870
select regexp_like('CD','(A|B)*(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:873
select regexp_like('ABCD','(A|B)*(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:876
select regexp_like('CD','(A|B)*?(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:879
select regexp_like('ABCD','(A|B)*?(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:880
select regexp_like('Oo','(?i)^(o)(?!.*\\1)')  ;
--#
-- source: t/regular_expressions_func.test:881
select regexp_like('abc12bc','(.*)\\d+\\1')  ;
--#
-- source: t/regular_expressions_func.test:882
select regexp_like('foo\n bar','(?m:(foo\\s*$))')  ;
--#
-- source: t/regular_expressions_func.test:883
select regexp_like('abcd','(.*)c')  ;
--#
-- source: t/regular_expressions_func.test:884
select regexp_like('abcd','(.*)(?=c)')  ;
--#
-- source: t/regular_expressions_func.test:885
select regexp_like('abcd','(.*)(?=c)c')  ;
--#
-- source: t/regular_expressions_func.test:886
select regexp_like('abcd','(.*)(?=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:887
select regexp_like('abcd','(.*)(?=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:888
select regexp_like('abcd','(.*)(?=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:889
select regexp_like('abcd','(.*)(?=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:890
select regexp_like('abcd','(.*)(?=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:891
select regexp_like('abcd','(.*)(?=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:892
select regexp_like('abcd','(.*)(?<=b)')  ;
--#
-- source: t/regular_expressions_func.test:893
select regexp_like('abcd','(.*)(?<=b)c')  ;
--#
-- source: t/regular_expressions_func.test:894
select regexp_like('abcd','(.*)(?<=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:895
select regexp_like('abcd','(.*)(?<=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:896
select regexp_like('abcd','(.*)(?<=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:897
select regexp_like('abcd','(.*)(?<=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:898
select regexp_like('abcd','(.*)(?<=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:899
select regexp_like('abcd','(.*)(?<=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:900
select regexp_like('abcd','(.*?)c')  ;
--#
-- source: t/regular_expressions_func.test:901
select regexp_like('abcd','(.*?)(?=c)')  ;
--#
-- source: t/regular_expressions_func.test:902
select regexp_like('abcd','(.*?)(?=c)c')  ;
--#
-- source: t/regular_expressions_func.test:903
select regexp_like('abcd','(.*?)(?=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:904
select regexp_like('abcd','(.*?)(?=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:905
select regexp_like('abcd','(.*?)(?=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:906
select regexp_like('abcd','(.*?)(?=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:907
select regexp_like('abcd','(.*?)(?=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:908
select regexp_like('abcd','(.*?)(?=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:909
select regexp_like('abcd','(.*?)(?<=b)')  ;
--#
-- source: t/regular_expressions_func.test:910
select regexp_like('abcd','(.*?)(?<=b)c')  ;
--#
-- source: t/regular_expressions_func.test:911
select regexp_like('abcd','(.*?)(?<=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:912
select regexp_like('abcd','(.*?)(?<=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:913
select regexp_like('abcd','(.*?)(?<=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:914
select regexp_like('abcd','(.*?)(?<=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:915
select regexp_like('abcd','(.*?)(?<=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:916
select regexp_like('abcd','(.*?)(?<=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:917
select regexp_like('2','2(]*)?$\\1')  ;
--#
-- source: t/regular_expressions_func.test:920
select regexp_like('x','(??{})')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:7
select regexp_like('bbbbXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:9
select regexp_like('bbbbXcXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+XX')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:11
select regexp_like('bbbbXXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:13
select regexp_like('bbbbXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:15
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+XX')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:17
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:19
select regexp_like('bbbbXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:21
select regexp_like('bbbbXcXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:23
select regexp_like('bbbbXXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:25
select regexp_like('bbbbXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:27
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:29
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:31
select regexp_like('bbbbXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:33
select regexp_like('bbbbXcXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:35
select regexp_like('bbbbXXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X][X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:37
select regexp_like('bbbbXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:39
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:41
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X][X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_utf-8.test:7
CREATE TABLE t1 (
  subject char(10),
  pattern char(10)
);
--#
-- source: t/regular_expressions_utf-8.test:17
SELECT regexp_instr( 'abc', 'a' );
--#
-- source: t/regular_expressions_utf-8.test:18
SELECT regexp_instr( 'abc', 'b' );
--#
-- source: t/regular_expressions_utf-8.test:19
SELECT regexp_instr( 'abc', 'c' );
--#
-- source: t/regular_expressions_utf-8.test:20
SELECT regexp_instr( 'abc', 'd' );
--#
-- source: t/regular_expressions_utf-8.test:21
SELECT regexp_instr( NULL, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:22
SELECT regexp_instr( 'a', NULL );
--#
-- source: t/regular_expressions_utf-8.test:23
SELECT regexp_instr( NULL, NULL );
--#
-- source: t/regular_expressions_utf-8.test:29
SELECT hex( concat(regexp_instr( 'a', 'a' )) );
--#
-- source: t/regular_expressions_utf-8.test:33
SELECT regexp_instr( 1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:34
SELECT regexp_instr( 1.1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:35
SELECT regexp_instr( 'a', 1 );
--#
-- source: t/regular_expressions_utf-8.test:36
SELECT regexp_instr( 'a', 1.1 );
--#
-- source: t/regular_expressions_utf-8.test:38
SELECT regexp_instr( subject, pattern ) FROM t1;
--#
-- source: t/regular_expressions_utf-8.test:41
SELECT regexp_instr( 'a', '[[:invalid_bracket_expression:]]' );
--#
-- source: t/regular_expressions_utf-8.test:45
SELECT regexp_instr( 'abcabcabc', 'a+', 1 );
--#
-- source: t/regular_expressions_utf-8.test:46
SELECT regexp_instr( 'abcabcabc', 'a+', 2 );
--#
-- source: t/regular_expressions_utf-8.test:47
SELECT regexp_instr( 'abcabcabc', 'b+', 1 );
--#
-- source: t/regular_expressions_utf-8.test:48
SELECT regexp_instr( 'abcabcabc', 'b+', 2 );
--#
-- source: t/regular_expressions_utf-8.test:49
SELECT regexp_instr( 'abcabcabc', 'b+', 3 );
--#
-- source: t/regular_expressions_utf-8.test:52
SELECT regexp_instr( 'a', 'a+', 3 );
--#
-- source: t/regular_expressions_utf-8.test:56
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:57
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 3 );
--#
-- source: t/regular_expressions_utf-8.test:58
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 4 );
--#
-- source: t/regular_expressions_utf-8.test:59
SELECT regexp_instr( 'abcabcabc', 'a+', 4, 2 );
--#
-- source: t/regular_expressions_utf-8.test:64
SELECT regexp_instr( 'a', 'a+', 1, 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:66
SELECT regexp_instr( 'a', 'a+', 1, 1, -1 );
--#
-- source: t/regular_expressions_utf-8.test:67
SELECT regexp_instr( 'a', 'a+', 1, 1, NULL );
--#
-- source: t/regular_expressions_utf-8.test:68
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 1, 0 );
--#
-- source: t/regular_expressions_utf-8.test:69
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 1, 1 );
--#
-- source: t/regular_expressions_utf-8.test:70
SELECT regexp_instr( 'aaabcabcabc', 'a+', 1, 1, 1 );
--#
-- source: t/regular_expressions_utf-8.test:74
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'c' );
--#
-- source: t/regular_expressions_utf-8.test:75
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'i' );
--#
-- source: t/regular_expressions_utf-8.test:76
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'ci' );
--#
-- source: t/regular_expressions_utf-8.test:77
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'cic' );
--#
-- source: t/regular_expressions_utf-8.test:80
SELECT regexp_instr( 'a', 'a+', 1, 1, 1, 'x' );
--#
-- source: t/regular_expressions_utf-8.test:81
SELECT regexp_instr( 'a', 'a+', 1, 1, 1, NULL );
--#
-- source: t/regular_expressions_utf-8.test:89
SELECT regexp_like( 'abc', 'a' );
--#
-- source: t/regular_expressions_utf-8.test:90
SELECT regexp_like( 'abc', 'b' );
--#
-- source: t/regular_expressions_utf-8.test:91
SELECT regexp_like( 'abc', 'c' );
--#
-- source: t/regular_expressions_utf-8.test:92
SELECT regexp_like( 'abc', 'd' );
--#
-- source: t/regular_expressions_utf-8.test:93
SELECT regexp_like( 'a', 'a.*' );
--#
-- source: t/regular_expressions_utf-8.test:94
SELECT regexp_like( 'ab', 'a.*' );
--#
-- source: t/regular_expressions_utf-8.test:95
SELECT regexp_like( NULL, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:96
SELECT regexp_like( 'a', NULL );
--#
-- source: t/regular_expressions_utf-8.test:97
SELECT regexp_like( NULL, NULL );
--#
-- source: t/regular_expressions_utf-8.test:103
SELECT hex( concat(regexp_like( 'a', 'a' )) );
--#
-- source: t/regular_expressions_utf-8.test:107
SELECT regexp_like( 'abc', 'A', 'i' );
--#
-- source: t/regular_expressions_utf-8.test:108
SELECT regexp_like( 'abc', 'A', 'c' );
--#
-- source: t/regular_expressions_utf-8.test:111
SELECT regexp_like( 'a', 'a+', 'x' );
--#
-- source: t/regular_expressions_utf-8.test:113
SELECT regexp_like( 'a', 'a+', 'cmnux' );
--#
-- source: t/regular_expressions_utf-8.test:114
SELECT regexp_like( 'a', 'a+', NULL );
--#
-- source: t/regular_expressions_utf-8.test:117
SELECT regexp_like( 1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:118
SELECT regexp_like( 1.1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:119
SELECT regexp_like( 'a', 1 );
--#
-- source: t/regular_expressions_utf-8.test:120
SELECT regexp_like( 'a', 1.1 );
--#
-- source: t/regular_expressions_utf-8.test:123
SELECT regexp_like('a', '[[:invalid_bracket_expression:]]');
--#
-- source: t/regular_expressions_utf-8.test:131
SELECT regexp_replace( 'aaa', 'a', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:132
SELECT regexp_replace( 'abc', 'b', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:133
SELECT regexp_replace( NULL, 'a', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:134
SELECT regexp_replace( 'aaa', NULL, 'X' );
--#
-- source: t/regular_expressions_utf-8.test:135
SELECT regexp_replace( 'aaa', 'a', NULL );
--#
-- source: t/regular_expressions_utf-8.test:140
SELECT concat( regexp_replace( 'aaa', 'a', 'X' ), 'x' );
--#
-- source: t/regular_expressions_utf-8.test:144
SELECT regexp_replace( 'aaa', 'a', 'X', 0 );
--#
-- source: t/regular_expressions_utf-8.test:145
SELECT regexp_replace( 'aaa', 'a', 'X', 1 );
--#
-- source: t/regular_expressions_utf-8.test:148
SELECT regexp_replace( 'a', 'a+', 'b', 3 );
--#
-- source: t/regular_expressions_utf-8.test:152
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'X', 0, 1 );
--#
-- source: t/regular_expressions_utf-8.test:153
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'X', 1, 1 );
--#
-- source: t/regular_expressions_utf-8.test:154
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'X', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:155
SELECT regexp_replace( 'aaabbccbbddaa', '(b+)', '<$1>', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:156
SELECT regexp_replace( 'aaabbccbbddaa', 'x+', 'x', 1, 0 );
--#
-- source: t/regular_expressions_utf-8.test:157
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'x', 1, 0 );
--#
-- source: t/regular_expressions_utf-8.test:158
SELECT regexp_replace( 'aaab', 'b', 'x', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:159
SELECT regexp_replace( 'aaabccc', 'b', 'x', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:162
SELECT regexp_replace( 'abcbdb', 'b', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:164
SELECT regexp_replace( 'abcbdb', 'b', 'X', 3 );
--#
-- source: t/regular_expressions_utf-8.test:165
SELECT regexp_replace( 'aaabcbdb', 'b', 'X', 1 );
--#
-- source: t/regular_expressions_utf-8.test:166
SELECT regexp_replace( 'aaabcbdb', 'b', 'X', 2 );
--#
-- source: t/regular_expressions_utf-8.test:167
SELECT regexp_replace( 'aaabcbdb', 'b', 'X', 3 );
--#
-- source: t/regular_expressions_utf-8.test:170
SELECT regexp_replace( 'a', '[[:invalid_bracket_expression:]]', '$1' );
--#
-- source: t/regular_expressions_utf-8.test:175
SELECT regexp_replace( 'aaa', 'a', 'X', 2 );
--#
-- source: t/regular_expressions_utf-8.test:176
SELECT regexp_replace( 'aaa', 'a', 'XX', 2 );
--#
-- source: t/regular_expressions_utf-8.test:184
SELECT regexp_substr( 'a' );
--#
-- source: t/regular_expressions_utf-8.test:187
SELECT regexp_substr( 'a', 'b', 'c', 'd', 'e', 'f' );
--#
-- source: t/regular_expressions_utf-8.test:190
SELECT regexp_substr( 'ab ac ad', '.d' );
--#
-- source: t/regular_expressions_utf-8.test:191
SELECT regexp_substr( 'ab ac ad', '.D' );
--#
-- source: t/regular_expressions_utf-8.test:196
SELECT concat( regexp_substr( 'aaa', 'a+' ), 'x' );
--#
-- source: t/regular_expressions_utf-8.test:200
SELECT regexp_substr( 'ab ac ad', 'a.', 0 );
--#
-- source: t/regular_expressions_utf-8.test:201
SELECT regexp_substr( 'ab ac ad', 'A.', 3 );
--#
-- source: t/regular_expressions_utf-8.test:202
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 1 );
--#
-- source: t/regular_expressions_utf-8.test:203
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 2 );
--#
-- source: t/regular_expressions_utf-8.test:204
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 3 );
--#
-- source: t/regular_expressions_utf-8.test:205
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 3 ) IS NULL;
--#
-- source: t/regular_expressions_utf-8.test:208
SELECT regexp_substr( 'ab ac ad', 'A.', 1, 1, 'c' );
--#
-- source: t/regular_expressions_utf-8.test:209
SELECT regexp_substr( 'ab\nac\nad', 'A.', 1, 1, 'i' );
--#
-- source: t/regular_expressions_utf-8.test:210
SELECT regexp_substr( 'ab\nac\nad', 'A.', 1, 1, 'im' );
--#
-- source: t/regular_expressions_utf-8.test:213
SELECT regexp_substr('a', '[[:invalid_bracket_expression:]]');
--#
-- source: t/regular_expressions_utf-8.test:216
CREATE TABLE t2 ( g GEOMETRY NOT NULL );
--#
-- source: t/regular_expressions_utf-8.test:217
INSERT INTO t2 VALUES ( POINT(1,2) );
--#
-- source: t/regular_expressions_utf-8.test:218
SELECT concat( regexp_like(g, g), 'x' ) FROM t2;
--#
-- source: t/regular_expressions_utf-8.test:234
SELECT regexp_instr( '', '((((((((){80}){}){11}){11}){11}){80}){11}){4}' );
--#
-- source: t/regular_expressions_utf-8.test:246
SELECT regexp_instr( '', '(((((((){120}){11}){11}){11}){80}){11}){4}' );
--#
-- source: t/regular_expressions_utf-8.test:251
SELECT regexp_instr( '', '((((((){11}){11}){11}){160}){11}){160}' );
--#
-- source: t/regular_expressions_utf-8.test:254
SELECT regexp_instr( '', '(((((){150}){11}){160}){11}){160}' );
--#
-- source: t/regular_expressions_utf-8.test:257
SELECT regexp_instr( '', '((((){255}){255}){255}){255}' );
--#
-- source: t/regular_expressions_utf-8.test:264
SELECT regexp_instr( 'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC', '(A+)+B' );
--#
-- source: t/regular_expressions_utf-8.test:313
PREPARE stmt1 FROM "select 'a' rlike ?";
--#
-- source: t/regular_expressions_utf-8.test:316
CREATE TABLE t1( a INT, subject CHAR(10) );
--#
-- source: t/regular_expressions_utf-8.test:317
CREATE TABLE t2( pattern CHAR(10) );
--#
-- source: t/regular_expressions_utf-8.test:319
insert into t1 values (0, 'apa');
--#
-- source: t/regular_expressions_utf-8.test:320
insert into t2 values ('apa');
--#
-- source: t/regular_expressions_utf-8_icu_58.test:6
SELECT regexp_like( 'abc\n123\n456\nxyz\n', '(?m)^\\d+\\R\\d+$' );
--#
-- source: t/regular_expressions_utf-8_icu_58.test:8
SELECT regexp_like( 'a\nb', '(*CR)a.b' );
--#
-- source: t/regular_expressions_utf-8_icu_58.test:9
SELECT regexp_like( 'a\nb', 'a\\vb' );
--#
-- source: t/regular_expressions_utf-8_icu_59.test:14
SELECT regexp_like('', "(((((((){120}){11}){11}){11}){80}){11}){4}" );
--#
-- source: t/regular_expressions_utf-8_icu_67.test:31
SELECT "hello hello" regexp '\\X' as yesno;
--#
-- source: t/removed_features.test:8
CREATE SCHEMA testdb;
--#
-- source: t/removed_features.test:41
CREATE TABLE testdb.t4 (
    a VARCHAR (200),
    b VARCHAR (10),
    c VARCHAR (100),
    KEY (a),
    KEY (b(5))
) PARTITION BY KEY(c) PARTITIONS 10;
--#
-- source: t/removed_features.test:52
CREATE TABLE testdb.t5 (
    a VARCHAR (10000),
    b VARCHAR (25),
    c VARCHAR (10),
    PRIMARY KEY (a(10),b,c(2))
);
--#
-- source: t/removed_features.test:73
CREATE TABLE testdb.t7 (
    a VARCHAR (200),
    b VARCHAR (10),
    c VARCHAR (100),
    KEY (a),
    KEY (b(5))
) PARTITION BY KEY(B) PARTITIONS 2;
--#
-- source: t/removed_features.test:83
CREATE TABLE testdb.t8 (
    A VARCHAR (200),
    B VARCHAR (10),
    C VARCHAR (100),
    KEY (A),
    KEY (B(5))
) PARTITION BY KEY(b) PARTITIONS 2;
--#
-- source: t/removed_features.test:93
CREATE TABLE testdb.m1 (
    firstname VARCHAR (25) NOT NULL,
    lastname VARCHAR (25) NOT NULL,
    username VARCHAR (16) NOT NULL,
    email VARCHAR (35),
    joined DATE NOT NULL
) PARTITION BY KEY(joined) PARTITIONS 6;
--#
-- source: t/removed_features.test:301
DROP SCHEMA testdb;
--#
-- source: t/rename.test:9
drop table if exists t0,t1,t2,t3,t4;
--#
-- source: t/rename.test:11
drop table if exists t0,t5,t6,t7,t8,t9,t1_1,t1_2,t9_1,t9_2;
--#
-- source: t/rename.test:14
create table t0 SELECT 1,"table 1";
--#
-- source: t/rename.test:15
create table t2 SELECT 2,"table 2";
--#
-- source: t/rename.test:16
create table t3 SELECT 3,"table 3";
--#
-- source: t/rename.test:17
rename table t0 to t1;
--#
-- source: t/rename.test:18
rename table t3 to t4, t2 to t3, t1 to t2, t4 to t1;
--#
-- source: t/rename.test:28
rename table t1 to t1;
--#
-- source: t/rename.test:30
rename table t3 to t4, t2 to t3, t1 to t2, t4 to t2;
--#
-- source: t/rename.test:31
show tables like "t_";
--#
-- source: t/rename.test:33
rename table t3 to t1, t2 to t3, t1 to t2, t4 to t1;
--#
-- source: t/rename.test:35
rename table t3 to t4, t5 to t3, t1 to t2, t4 to t1;
--#
-- source: t/rename.test:73
drop table t2, t4;
--#
-- source: t/rename.test:91
alter table v1 rename to v2;
--#
-- source: t/rename.test:102
SET @orig_innodb_file_per_table= @@innodb_file_per_table;
--#
-- source: t/rename.test:104
create table t1(f1 int) engine=innodb;
--#
-- source: t/rename.test:106
rename table test.t1 to nonexistingdb.t2;
--#
-- source: t/rename.test:128
CREATE TABLE t2 (j INT);
--#
-- source: t/rename.test:136
RENAME TABLE t1 TO t3;
--#
-- source: t/rename.test:145
RENAME TABLE t3 TO t4, t4 TO t5;
--#
-- source: t/rename.test:153
CREATE TABLE t1 (fk INT, FOREIGN KEY(fk) REFERENCES t3(pk));
--#
-- source: t/rename.test:155
CREATE TABLE t0 (pk INT PRIMARY KEY);
--#
-- source: t/rename.test:156
LOCK TABLES t0 WRITE;
--#
-- source: t/rename.test:158
RENAME TABLE t0 TO t3;
--#
-- source: t/rename.test:160
LOCK TABLES t1 READ, t0 WRITE;
--#
-- source: t/rename.test:164
LOCK TABLES t1 WRITE, t0 WRITE;
--#
-- source: t/rename.test:184
LOCK TABLES t5 WRITE;
--#
-- source: t/rename.test:202
LOCK TABLES t2 READ, t4 WRITE;
--#
-- source: t/rename.test:207
INSERT INTO t5 values (1);
--#
-- source: t/rename.test:212
LOCK TABLES t2 READ, t5 WRITE, t5 AS a WRITE, t5 AS b READ;
--#
-- source: t/rename.test:224
LOCK TABLES t2 WRITE, t4 WRITE;
--#
-- source: t/rename.test:275
CREATE TABLE t6(k INT);
--#
-- source: t/rename.test:276
LOCK TABLES t4 WRITE, t5 WRITE, t6 WRITE;
--#
-- source: t/rename.test:315
CREATE TABLE t2 (j INT) ENGINE=InnoDB;
--#
-- source: t/rename.test:316
CREATE TABLE t3 (k INT) ENGINE=InnoDB;
--#
-- source: t/rename.test:317
CREATE TABLE t4 (l INT) ENGINE=InnoDB;
--#
-- source: t/rename.test:366
RENAME TABLE v1 TO v2;
--#
-- source: t/rename.test:368
LOCK TABLES v1 READ;
--#
-- source: t/rename.test:380
RENAME TABLE v1 TO v3;
--#
-- source: t/rename.test:382
INSERT INTO v3 VALUES (1);
--#
-- source: t/rename.test:390
SELECT * FROM v3;
--#
-- source: t/rename.test:399
LOCK TABLES v2 WRITE, v3 WRITE;
--#
-- source: t/rename.test:400
RENAME TABLE v2 TO v0, v3 TO v2, v0 TO v3;
--#
-- source: t/rename.test:414
SELECT * FROM v0;
--#
-- source: t/rename.test:429
CREATE TABLE t3 (fk INT);
--#
-- source: t/rename.test:430
CREATE TABLE t4 (pk INT NOT NULL, UNIQUE(pk));
--#
-- source: t/rename.test:442
RENAME TABLE t1 TO t0, t4 TO t1, t0 TO t4;
--#
-- source: t/rename.test:450
SELECT unique_constraint_name FROM information_schema.referential_constraints WHERE table_name = 't3';
--#
-- source: t/rename.test:457
SET foreign_key_checks = 0;
--#
-- source: t/rename.test:459
SET foreign_key_checks = 1;
--#
-- source: t/rename.test:460
CREATE TABLE t1 (pk INT NOT NULL, UNIQUE(pk));
--#
-- source: t/rename.test:464
RENAME TABLE t1 TO t4;
--#
-- source: t/rename_debug.test:13
SET SESSION debug="+d,abort_rename_after_update";
--#
-- source: t/rename_debug.test:19
SET SESSION debug="-d,abort_rename_after_update";
--#
-- source: t/rename_debug.test:53
SET DEBUG_SYNC='open_tables_after_open_and_process_table SIGNAL opened WAIT_FOR go';
--#
-- source: t/rename_debug.test:58
SET DEBUG_SYNC='now WAIT_FOR opened';
--#
-- source: t/rename_debug_myisam.test:32
CREATE TABLE t0 (m INT) ENGINE=MyISAM;
--#
-- source: t/rename_debug_myisam.test:39
LOCK TABLES t1 WRITE, t2 WRITE, t0 WRITE;
--#
-- source: t/rename_debug_myisam.test:49
SELECT * FROM t00;
--#
-- source: t/rename_debug_myisam.test:53
SELECT * FROM t01;
--#
-- source: t/rename_debug_myisam.test:93
CREATE TABLE t0 (l INT) ENGINE=MyISAM;
--#
-- source: t/rename_debug_myisam.test:95
LOCK TABLES t0 WRITE, t1 WRITE;
--#
-- source: t/rename_debug_myisam.test:105
SELECT * FROM mysqltest.t0;
--#
-- source: t/rename_myisam.test:14
RENAME TABLE t1 TO tt1;
--#
-- source: t/rename_myisam.test:19
RENAME TABLE tt1 TO tt1tt1;
--#
-- source: t/rename_myisam.test:24
RENAME TABLE tt1tt1 TO ttt1ttt1ttt1ttt1_xyz;
--#
-- source: t/rename_myisam.test:29
RENAME TABLE ttt1ttt1ttt1ttt1_xyz TO tttttttttttttttt1_abc;
--#
-- source: t/rename_myisam.test:34
RENAME TABLE tttttttttttttttt1_abc TO t1;
--#
-- source: t/rename_myisam.test:56
LOCK TABLES t1 WRITE, t2 WRITE, t3 WRITE, t0 WRITE;
--#
-- source: t/rename_myisam.test:105
RENAME TABLE t1 TO mysqltest.t1;
--#
-- source: t/rename_myisam.test:107
INSERT INTO mysqltest.t1 VALUES (1);
--#
-- source: t/rename_myisam.test:127
DROP TABLE mysqltest.t1;
--#
-- source: t/rename_myisam.test:135
CREATE TABLE t4 (l INT) ENGINE=MyISAM;
--#
-- source: t/rename_myisam.test:169
LOCK TABLES t4 WRITE, t1 WRITE;
--#
-- source: t/rename_roles.test:8
CREATE USER u1, r1;
--#
-- source: t/rename_roles.test:10
RENAME USER u1 TO u11;
--#
-- source: t/rename_roles.test:12
ALTER USER u1 DEFAULT ROLE ALL;
--#
-- source: t/rename_roles.test:14
ALTER USER anything DEFAULT ROLE ALL;
--#
-- source: t/rename_roles.test:15
ALTER USER u11 DEFAULT ROLE ALL;
--#
-- source: t/rename_roles.test:18
DROP USER u11, r1;
--#
-- source: t/rename_roles.test:24
CREATE USER u3@localhost;
--#
-- source: t/rename_roles.test:26
CREATE ROLE r2;
--#
-- source: t/rename_roles.test:27
GRANT r1 TO u1@localhost;
--#
-- source: t/rename_roles.test:28
GRANT r2 TO u1@localhost WITH ADMIN OPTION;
--#
-- source: t/rename_roles.test:30
CREATE TABLE db1.t1 (c1 INT);
--#
-- source: t/rename_roles.test:31
GRANT SELECT ON db1.t1 TO r1;
--#
-- source: t/rename_roles.test:32
GRANT INSERT ON *.* TO r2;
--#
-- source: t/rename_roles.test:33
ALTER USER u1@localhost DEFAULT ROLE r1,r2;
--#
-- source: t/rename_roles.test:38
SHOW GRANTS FOR u1@localhost USING r1;
--#
-- source: t/rename_roles.test:42
RENAME USER r1 TO r2;
--#
-- source: t/rename_roles.test:43
RENAME USER u1@localhost TO u2@localhost, u3@localhost TO u1@localhost;
--#
-- source: t/rename_roles.test:44
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
--#
-- source: t/rename_roles.test:47
SELECT CURRENT_ROLE();
--#
-- source: t/rename_roles.test:50
SELECT * FROM db1.t1;
--#
-- source: t/rename_roles.test:53
SELECT CURRENT_USER(), CURRENT_ROLE();
--#
-- source: t/rename_roles.test:57
SHOW GRANTS FOR u2@localhost USING r1;
--#
-- source: t/rename_roles.test:64
DROP ROLE r2;
--#
-- source: t/rename_roles.test:73
CREATE USER usr, role_usr;
--#
-- source: t/rename_roles.test:74
RENAME USER role_usr to role_usr_test;
--#
-- source: t/rename_roles.test:75
GRANT role_usr_test to usr;
--#
-- source: t/rename_roles.test:79
RENAME USER role_usr_test to role_usr;
--#
-- source: t/rename_roles.test:81
REVOKE role_usr_test from usr;
--#
-- source: t/rename_roles.test:83
DROP USER usr, role_usr;
--#
-- source: t/rename_roles.test:99
DROP USER usr;
--#
-- source: t/rename_roles.test:101
DROP USER role_usr;
--#
-- source: t/rename_roles.test:106
CREATE USER u5;
--#
-- source: t/rename_roles.test:108
GRANT ALL ON test.* TO r2;
--#
-- source: t/rename_roles.test:109
GRANT r1, r2, r3 TO u5;
--#
-- source: t/rename_roles.test:110
ALTER USER u5 DEFAULT ROLE r2,r3;
--#
-- source: t/rename_roles.test:111
RENAME USER u5 to u1;
--#
-- source: t/rename_roles.test:113
SELECT current_role();
--#
-- source: t/rename_roles.test:114
SET ROLE DEFAULT;
--#
-- source: t/rename_roles.test:121
RENAME USER u1 to u2;
--#
-- source: t/rename_roles.test:122
GRANT r3 TO u2;
--#
-- source: t/rename_roles.test:123
ALTER USER u2 DEFAULT ROLE r1, r2, r3;
--#
-- source: t/rename_roles.test:134
rename user r2 to r22;
--#
-- source: t/rename_roles.test:135
REVOKE r2 FROM u2;
--#
-- source: t/rename_roles.test:136
RENAME USER r2 to r22;
--#
-- source: t/rename_roles.test:139
DROP ROLE r1,r22, r3;
--#
-- source: t/rename_roles.test:151
GRANT r2 TO r3;
--#
-- source: t/rename_roles.test:152
GRANT r3 to u1;
--#
-- source: t/rename_roles.test:154
RENAME USER r3 to r33;
--#
-- source: t/rename_roles.test:157
DROP ROLE r3;
--#
-- source: t/rename_roles.test:160
DROP ROLE r1, r2, r33;
--#
-- source: t/rename_roles.test:171
REVOKE r3 FROM u1;
--#
-- source: t/rename_sync.test:33
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST WHERE INFO LIKE "RENAME TABLE%" INTO @thread_id;
--#
-- source: t/renamedb.test:37
rename database testdb1 to testdb2;
--#
-- source: t/repair.test:21
create table t1 SELECT 1,"table 1";
--#
-- source: t/repair.test:23
alter table t1 ENGINE=HEAP;
--#
-- source: t/repair.test:30
create table t1(id int PRIMARY KEY, st varchar(10), KEY st_key(st));
--#
-- source: t/repair.test:31
insert into t1 values(1, "One");
--#
-- source: t/repair.test:35
repair table t1 extended;
--#
-- source: t/repair.test:44
create table t1 engine=myisam SELECT 1,"table 1";
--#
-- source: t/repair.test:58
REPAIR TABLE test.t1 USE_FRM;
--#
-- source: t/repair.test:66
SET myisam_sort_buffer_size=4096;
--#
-- source: t/repair.test:93
SET myisam_sort_buffer_size=4496;
--#
-- source: t/repair.test:123
DROP TABLE IF EXISTS tt1;
--#
-- source: t/repair.test:125
CREATE TEMPORARY TABLE tt1 (c1 INT);
--#
-- source: t/repair.test:126
REPAIR TABLE tt1 USE_FRM;
--#
-- source: t/repair.test:155
set @@autocommit= 0;
--#
-- source: t/repair.test:156
repair table t1, t2;
--#
-- source: t/repair.test:157
set @@autocommit= default;
--#
-- source: t/replace.test:9
CREATE TABLE t1 (
  gesuchnr int(11) DEFAULT '0' NOT NULL,
  benutzer_id int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (gesuchnr,benutzer_id)
);
--#
-- source: t/replace.test:15
replace into t1 (gesuchnr,benutzer_id) values (2,1);
--#
-- source: t/replace.test:16
replace into t1 (gesuchnr,benutzer_id) values (1,1);
--#
-- source: t/replace.test:26
create table t1 (a tinyint not null auto_increment primary key, b char(20) default "default_value");
--#
-- source: t/replace.test:27
insert into t1 values (126,"first"),(63, "middle"),(0,"last");
--#
-- source: t/replace.test:29
insert into t1 values (0,"error");
--#
-- source: t/replace.test:31
replace into t1 values (0,"error");
--#
-- source: t/replace.test:32
replace into t1 values (126,"first updated");
--#
-- source: t/replace.test:43
CREATE VIEW v1 AS SELECT f1 FROM t1 WHERE f1 = 0 WITH CHECK OPTION;
--#
-- source: t/replace.test:45
REPLACE INTO v1 (f1) VALUES (1);
--#
-- source: t/replica_allow_higher_version_source_privileges.test:17
SET @original_REPLICA_ALLOW_HIGHER_VERSION_SOURCE = @@global.REPLICA_ALLOW_HIGHER_VERSION_SOURCE;
--#
-- source: t/replica_allow_higher_version_source_privileges.test:33
CREATE USER rpl_admin@localhost IDENTIFIED BY 'rpl_admin';
--#
-- source: t/replica_allow_higher_version_source_privileges.test:34
GRANT REPLICATION_SLAVE_ADMIN ON *.* TO rpl_admin@localhost;
--#
-- source: t/replica_allow_higher_version_source_privileges.test:49
GRANT SYSTEM_VARIABLES_ADMIN, REPLICATION_SLAVE_ADMIN ON *.* TO admin@localhost;
--#
-- source: t/replica_allow_higher_version_source_privileges.test:54
GRANT SYSTEM_VARIABLES_ADMIN, REPLICATION_SLAVE_ADMIN, SUPER ON *.* TO superadmin@localhost;
--#
-- source: t/replica_allow_higher_version_source_privileges.test:59
GRANT SYSTEM_VARIABLES_ADMIN, REPLICATION_SLAVE_ADMIN, SYSTEM_USER ON *.* TO sysadmin@localhost;
--#
-- source: t/replica_allow_higher_version_source_privileges.test:136
DROP USER rpl_admin@localhost;
--#
-- source: t/reset_connection.test:11
CREATE DATABASE wl6797;
--#
-- source: t/reset_connection.test:12
USE wl6797;
--#
-- source: t/reset_connection.test:19
PREPARE x FROM 'INSERT INTO t1 VALUES (1), (2)';
--#
-- source: t/reset_connection.test:20
EXECUTE x;
--#
-- source: t/reset_connection.test:32
CREATE TEMPORARY TABLE temp1(a int);
--#
-- source: t/reset_connection.test:33
INSERT INTO temp1 VALUES (1),(2),(3),(4);
--#
-- source: t/reset_connection.test:34
SELECT * FROM temp1 ORDER BY 1;
--#
-- source: t/reset_connection.test:45
set @a:=1;
--#
-- source: t/reset_connection.test:58
SHOW SESSION VARIABLES like 'autocommit';
--#
-- source: t/reset_connection.test:59
SHOW SESSION VARIABLES like 'transaction_isolation';
--#
-- source: t/reset_connection.test:60
SHOW SESSION VARIABLES like 'character_set_client';
--#
-- source: t/reset_connection.test:61
SHOW SESSION VARIABLES like 'character_set_connection';
--#
-- source: t/reset_connection.test:62
SHOW SESSION VARIABLES like 'max_join_size';
--#
-- source: t/reset_connection.test:64
set transaction_isolation='SERIALIZABLE';
--#
-- source: t/reset_connection.test:66
set max_join_size=100;
--#
-- source: t/reset_connection.test:69
set max_join_size=1000;
--#
-- source: t/reset_connection.test:96
SHOW STATUS like 'Table_open_cache_hits';
--#
-- source: t/reset_connection.test:97
SHOW STATUS like 'Opened_tables';
--#
-- source: t/reset_connection.test:98
CREATE TABLE newt( a int );
--#
-- source: t/reset_connection.test:99
INSERT INTO newt VALUES (1),(2);
--#
-- source: t/reset_connection.test:100
SELECT * FROM newt ORDER BY 1;
--#
-- source: t/reset_connection.test:101
DELETE FROM newt;
--#
-- source: t/reset_connection.test:102
DROP TABLE newt;
--#
-- source: t/reset_connection.test:130
CREATE TABLE t2(a int not null auto_increment, key(a));
--#
-- source: t/reset_connection.test:131
SHOW SESSION VARIABLES like 'last_insert_id';
--#
-- source: t/reset_connection.test:138
INSERT INTO t2 VALUES (NULL), (NULL);
--#
-- source: t/reset_connection.test:162
DROP DATABASE wl6797;
--#
-- source: t/reset_connection.test:169
create user 'user_wl6797'@'localhost';
--#
-- source: t/reset_connection.test:170
grant all privileges on *.* to  'user_wl6797'@'localhost';
--#
-- source: t/reset_connection.test:171
ALTER USER user_wl6797@localhost PASSWORD EXPIRE;
--#
-- source: t/reset_connection.test:175
DROP USER user_wl6797@localhost;
--#
-- source: t/reset_connection.test:192
CREATE DATABASE T18329560;
--#
-- source: t/reset_connection.test:193
USE T18329560;
--#
-- source: t/reset_connection.test:194
CREATE TABLE T(a DOUBLE);
--#
-- source: t/reset_connection.test:195
SET SESSION RAND_SEED1=1;
--#
-- source: t/reset_connection.test:196
SET SESSION RAND_SEED2=1;
--#
-- source: t/reset_connection.test:197
INSERT INTO T VALUES(rand());
--#
-- source: t/reset_connection.test:203
SELECT IF(a=rand(),'1','0') FROM T;
--#
-- source: t/reset_connection.test:205
DROP DATABASE T18329560;
--#
-- source: t/reset_connection.test:207
SET SESSION SORT_BUFFER_SIZE= 1;
--#
-- source: t/reset_connection.test:213
SET PROFILING=1;
--#
-- source: t/reset_connection.test:221
SELECT 2;
--#
-- source: t/reset_connection.test:232
SET @saved_wait_timeout = @@global.wait_timeout;
--#
-- source: t/reset_connection.test:233
SET @saved_interactive_timeout = @@global.interactive_timeout;
--#
-- source: t/reset_connection.test:239
SELECT @@session.wait_timeout - @@global.wait_timeout;
--#
-- source: t/reset_persisted_variables.test:24
select * from performance_schema.persisted_variables ORDER BY 1;
--#
-- source: t/reset_persisted_variables.test:70
SET DEBUG_SYNC='in_set_persist_variables SIGNAL set WAIT_FOR go';
--#
-- source: t/reset_persisted_variables.test:74
SET DEBUG_SYNC='now WAIT_FOR set';
--#
-- source: t/reset_persisted_variables.test:89
SELECT count(*) FROM performance_schema.persisted_variables
  WHERE variable_name = 'max_connections';
--#
-- source: t/resource_group_bugs_debug.test:11
SET DEBUG='+d,make_sure_cpu_affinity_is_dropped';
--#
-- source: t/resource_group_bugs_debug.test:14
SET DEBUG='-d,make_sure_cpu_affinity_is_dropped';
--#
-- source: t/resource_group_unsupported.test:22
SELECT * FROM INFORMATION_SCHEMA.RESOURCE_GROUPS;
--#
-- source: t/restart_server.test:69
GRANT SHUTDOWN ON *.* TO u1@localhost;
--#
-- source: t/restart_server.test:75
REVOKE SHUTDOWN ON *.* FROM u1@localhost;
--#
-- source: t/revoke_if_exists.test:8
CREATE DATABASE wl14690;
--#
-- source: t/revoke_if_exists.test:9
CREATE USER u1,u2,u3,u4;
--#
-- source: t/revoke_if_exists.test:11
CREATE TABLE wl14690.t(i int, j int);
--#
-- source: t/revoke_if_exists.test:19
REVOKE ALL ON *.* FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:21
SELECT COUNT(*) FROM mysql.user where user = 'unknown_user';
--#
-- source: t/revoke_if_exists.test:23
REVOKE SELECT ON *.* FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:27
REVOKE ALL PRIVILEGES, GRANT OPTION FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:31
REVOKE PROXY ON u1 FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:34
REVOKE r1 FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:42
REVOKE ALL ON wl14690.* FROM u1;
--#
-- source: t/revoke_if_exists.test:47
GRANT SELECT, INSERT (i) ON wl14690.t TO u1, u2;
--#
-- source: t/revoke_if_exists.test:48
GRANT SYSTEM_VARIABLES_ADMIN,TABLE_ENCRYPTION_ADMIN ON *.* TO u2;
--#
-- source: t/revoke_if_exists.test:49
GRANT CREATE ROUTINE ON wl14690.* TO u1;
--#
-- source: t/revoke_if_exists.test:50
GRANT CREATE USER, EVENT, TRIGGER, CREATE TABLESPACE, CREATE ROLE, DROP ROLE ON *.* TO u2;
--#
-- source: t/revoke_if_exists.test:51
GRANT EXECUTE ON FUNCTION wl14690.fun TO u1,u3;
--#
-- source: t/revoke_if_exists.test:65
GRANT INSERT (i) ON wl14690.t TO u1, u2;
--#
-- source: t/revoke_if_exists.test:66
GRANT r1 TO u2;
--#
-- source: t/revoke_if_exists.test:71
REVOKE SELECT, INSERT (i) ON wl14690.t FROM u1, u2, unknown_user;
--#
-- source: t/revoke_if_exists.test:73
REVOKE TABLE_ENCRYPTION_ADMIN ON *.* FROM unknown_user, u2;
--#
-- source: t/revoke_if_exists.test:75
REVOKE r1 FROM unknown_user, u2;
--#
-- source: t/revoke_if_exists.test:107
REVOKE PROXY ON u3 FROM u1;
--#
-- source: t/revoke_if_exists.test:109
REVOKE IF EXISTS PROXY ON u3 FROM unknown_user, u1;
--#
-- source: t/revoke_if_exists.test:111
REVOKE IF EXISTS PROXY ON u3 FROM u1;
--#
-- source: t/revoke_if_exists.test:112
REVOKE IF EXISTS PROXY ON u3 FROM r1;
--#
-- source: t/revoke_if_exists.test:114
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE ON *.* to u1;
--#
-- source: t/revoke_if_exists.test:116
REVOKE SELECT ON wl14690.* FROM u1;
--#
-- source: t/revoke_if_exists.test:118
REVOKE IF EXISTS SELECT ON wl14690.* FROM u1;
--#
-- source: t/revoke_if_exists.test:119
REVOKE IF EXISTS SELECT ON wl14690.* FROM r1;
--#
-- source: t/revoke_if_exists.test:120
REVOKE IF EXISTS INSERT (i) ON wl14690.t FROM u4;
--#
-- source: t/revoke_if_exists.test:121
REVOKE IF EXISTS INSERT (j) ON wl14690.t FROM u4;
--#
-- source: t/revoke_if_exists.test:122
REVOKE IF EXISTS ENCRYPTION_KEY_ADMIN, APPLICATION_PASSWORD_ADMIN ON *.* FROM u4;
--#
-- source: t/revoke_if_exists.test:124
REVOKE role1 FROM u1;
--#
-- source: t/revoke_if_exists.test:128
REVOKE r1, role1 FROM u1;
--#
-- source: t/revoke_if_exists.test:143
REVOKE IF EXISTS SELECT ON *.* FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:149
REVOKE IF EXISTS SELECT, INSERT, UPDATE ON *.* FROM u1;
--#
-- source: t/revoke_if_exists.test:155
REVOKE ALL ON *.* FROM u2;
--#
-- source: t/revoke_if_exists.test:156
REVOKE ALL ON *.* FROM u3;
--#
-- source: t/revoke_if_exists.test:157
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE on wl14690.* to u1;
--#
-- source: t/revoke_if_exists.test:158
GRANT SELECT ON wl14690.* TO u2;
--#
-- source: t/revoke_if_exists.test:159
GRANT UPDATE, SELECT ON wl14690.* TO u3;
--#
-- source: t/revoke_if_exists.test:161
REVOKE IF EXISTS SELECT ON wl14690.* FROM u1, u2, u3;
--#
-- source: t/revoke_if_exists.test:163
REVOKE role1 FROM u1, u2;
--#
-- source: t/revoke_if_exists.test:169
SHOW GRANTS FOR u3;
--#
-- source: t/revoke_if_exists.test:174
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE on *.* to u1;
--#
-- source: t/revoke_if_exists.test:175
GRANT SELECT ON *.* TO u2;
--#
-- source: t/revoke_if_exists.test:176
GRANT SELECT ON wl14690.* TO u3;
--#
-- source: t/revoke_if_exists.test:180
REVOKE DELETE, SELECT ON wl14690.* FROM u1, u2, u3;
--#
-- source: t/revoke_if_exists.test:182
REVOKE IF EXISTS DELETE, SELECT ON wl14690.* FROM unknown_user, u1, u2;
--#
-- source: t/revoke_if_exists.test:183
REVOKE IF EXISTS DELETE, SELECT ON wl14690.* FROM u1, u2, u3;
--#
-- source: t/revoke_if_exists.test:184
REVOKE IF EXISTS DELETE, SELECT ON wl14690.* FROM r1;
--#
-- source: t/revoke_if_exists.test:186
REVOKE IF EXISTS SYSTEM_VARIABLES_ADMIN,TABLE_ENCRYPTION_ADMIN,XA_RECOVER_ADMIN
ON *.* FROM u1,u2,u3,u4,r1;
--#
-- source: t/revoke_if_exists.test:198
GRANT SYSTEM_VARIABLES_ADMIN,TABLE_ENCRYPTION_ADMIN,XA_RECOVER_ADMIN ON *.* TO u1;
--#
-- source: t/revoke_if_exists.test:199
GRANT UPDATE, SELECT ON *.* TO u2;
--#
-- source: t/revoke_if_exists.test:201
GRANT SYSTEM_VARIABLES_ADMIN,TABLE_ENCRYPTION_ADMIN,XA_RECOVER_ADMIN ON *.* TO u3;
--#
-- source: t/revoke_if_exists.test:207
REVOKE IF EXISTS UPDATE, SELECT ON *.* FROM u1, u2, unknown_user;
--#
-- source: t/revoke_if_exists.test:209
REVOKE IF EXISTS TABLE_ENCRYPTION_ADMIN,XA_RECOVER_ADMIN ON *.* FROM unknown_user, u3, u1;
--#
-- source: t/revoke_if_exists.test:263
REVOKE DYNAMIC_PRIV1, DYNAMIC_PRIV2 ON wl14690.* FROM u1;
--#
-- source: t/revoke_if_exists.test:265
REVOKE IF EXISTS DYNAMIC_PRIV1, DYNAMIC_PRIV2 ON wl14690.* FROM u1;
--#
-- source: t/revoke_if_exists.test:267
REVOKE IF EXISTS DYNAMIC_PRIV1, DYNAMIC_PRIV2 ON wl14690.* FROM unknown_user;
--#
-- source: t/revoke_if_exists.test:282
REVOKE r1 FROM u1;
--#
-- source: t/revoke_if_exists.test:286
REVOKE r1 FROM u1,u2,u3,r2;
--#
-- source: t/revoke_if_exists.test:295
DROP USER u1,u2,u3,u4;
--#
-- source: t/revoke_if_exists.test:297
DROP DATABASE wl14690;
--#
-- source: t/rewrite_general_log.test:10
CALL mtr.add_suppression('Following users were specified in CREATE USER IF NOT EXISTS but they already exist');
--#
-- source: t/rewrite_general_log.test:11
CALL mtr.add_suppression('Following users were specified in ALTER USER IF EXISTS but they do not exist');
--#
-- source: t/rewrite_general_log.test:27
set charset default,@dummy='A';
--#
-- source: t/rewrite_general_log.test:30
set names default,@dummy='c';
--#
-- source: t/rewrite_general_log.test:34
CREATE TABLE     t1(f1 INT, f2 INT, f3 INT, f4 INT);
--#
-- source: t/rewrite_general_log.test:35
CREATE PROCEDURE proc_rewrite_1() INSERT INTO test.t1 VALUES ("hocus pocus");
--#
-- source: t/rewrite_general_log.test:36
CREATE FUNCTION  func_rewrite_1(i INT) RETURNS INT DETERMINISTIC RETURN i+1;
--#
-- source: t/rewrite_general_log.test:38
CREATE USER test_user1 IDENTIFIED WITH caching_sha2_password BY 'azundris1';
--#
-- source: t/rewrite_general_log.test:39
GRANT SELECT(f2), INSERT(f3), INDEX, UPDATE(f1,f3, f2, f4), ALTER on
      test.t1 TO test_user1;
--#
-- source: t/rewrite_general_log.test:41
GRANT ALL ON PROCEDURE test.proc_rewrite_1 TO test_user1;
--#
-- source: t/rewrite_general_log.test:42
GRANT EXECUTE ON FUNCTION test.func_rewrite_1 TO test_user1;
--#
-- source: t/rewrite_general_log.test:44
CREATE USER test_user3@localhost IDENTIFIED WITH caching_sha2_password BY 'meow' REQUIRE SSL;
--#
-- source: t/rewrite_general_log.test:45
GRANT SELECT,USAGE ON test.* TO test_user3@localhost;
--#
-- source: t/rewrite_general_log.test:46
ALTER USER test_user3@localhost IDENTIFIED BY 'meow'
      REQUIRE X509 WITH
      MAX_QUERIES_PER_HOUR 1 MAX_UPDATES_PER_HOUR 2
      MAX_CONNECTIONS_PER_HOUR 3 MAX_USER_CONNECTIONS 4;
--#
-- source: t/rewrite_general_log.test:50
GRANT USAGE ON test.* TO test_user3@localhost WITH GRANT OPTION;
--#
-- source: t/rewrite_general_log.test:51
ALTER USER test_user3@localhost REQUIRE NONE;
--#
-- source: t/rewrite_general_log.test:54
DROP PROCEDURE proc_rewrite_1;
--#
-- source: t/rewrite_general_log.test:55
DROP FUNCTION  func_rewrite_1;
--#
-- source: t/rewrite_general_log.test:59
CREATE USER test_user2 IDENTIFIED WITH caching_sha2_password BY 'azundris2';
--#
-- source: t/rewrite_general_log.test:63
CHANGE REPLICATION SOURCE TO SOURCE_PASSWORD='azundris3';
--#
-- source: t/rewrite_general_log.test:67
CREATE USER 'test_user4'@'localhost' IDENTIFIED WITH caching_sha2_password;
--#
-- source: t/rewrite_general_log.test:68
ALTER USER 'test_user4'@'localhost' IDENTIFIED BY 'azundris4';
--#
-- source: t/rewrite_general_log.test:70
CREATE USER test_user8 IDENTIFIED BY '';
--#
-- source: t/rewrite_general_log.test:71
ALTER USER test_user8 IDENTIFIED BY '';
--#
-- source: t/rewrite_general_log.test:76
CREATE USER u1, u2;
--#
-- source: t/rewrite_general_log.test:77
GRANT CREATE USER ON *.* to 'u1' WITH GRANT OPTION;
--#
-- source: t/rewrite_general_log.test:80
ALTER USER u1 IDENTIFIED BY '123' REPLACE '', u2 IDENTIFIED BY '456'
              PASSWORD REQUIRE CURRENT OPTIONAL;
--#
-- source: t/rewrite_general_log.test:82
ALTER USER u2 IDENTIFIED BY 'xyz', u1 IDENTIFIED BY 'abc' REPLACE '123';
--#
-- source: t/rewrite_general_log.test:90
DROP USER 'test_user4'@'localhost';
--#
-- source: t/rewrite_general_log.test:91
DROP USER 'test_user3'@'localhost';
--#
-- source: t/rewrite_general_log.test:92
DROP USER test_user9, test_user8;
--#
-- source: t/rewrite_general_log.test:93
DROP USER test_user2;
--#
-- source: t/rewrite_general_log.test:94
DROP USER test_user1;
--#
-- source: t/rewrite_general_log.test:97
CREATE TABLE test_log (argument TEXT);
--#
-- source: t/rewrite_general_log.test:100
INTO TABLE test_log FIELDS TERMINATED BY '\n' LINES TERMINATED BY '\n';
--#
-- source: t/rewrite_general_log.test:105
SELECT argument FROM test_log WHERE argument LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_general_log.test:108
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_general_log.test:113
SELECT TRIM(LEADING '\t' FROM MID(argument,LOCATE('Query',argument)+5)) FROM
                test_log WHERE (argument LIKE '%BY %' OR argument LIKE '%AS %'
                OR argument LIKE '%PASSWORD %')
                AND argument NOT LIKE '%Prepare%';
--#
-- source: t/rewrite_general_log.test:118
SELECT argument FROM mysql.general_log WHERE (argument LIKE '%BY %' OR
                    argument LIKE '%AS %' OR argument LIKE '%PASSWORD %')
                    AND command_type NOT LIKE 'Prepare';
--#
-- source: t/rewrite_general_log.test:124
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('set ','character set %');
--#
-- source: t/rewrite_general_log.test:125
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('set ','names %');
--#
-- source: t/rewrite_general_log.test:126
SELECT argument FROM mysql.general_log WHERE argument LIKE 'GRANT %' AND command_type NOT LIKE 'Prepare';
--#
-- source: t/rewrite_general_log.test:130
SELECT COUNT(*)=1 OR COUNT(*)=2 FROM mysql.general_log WHERE argument LIKE 'CREATE USER%' AND argument LIKE CONCAT('%AS %');
--#
-- source: t/rewrite_general_log.test:136
EXPLAIN SELECT @a=5,@b:=10,@c:=20,@d:=40+5,(@e:=80)+5;
--#
-- source: t/rewrite_general_log.test:147
SET @sql='SELECT command_type, argument FROM mysql.general_log WHERE argument LIKE "%Bug#16953758%"';
--#
-- source: t/rewrite_general_log.test:157
SET @sql='DROP TABLE 18616826_does_not_exist';
--#
-- source: t/rewrite_general_log.test:162
SELECT command_type, argument FROM mysql.general_log WHERE argument LIKE "DROP TABLE 18616826_does_not_exist";
--#
-- source: t/rewrite_general_log.test:184
CREATE USER 'plaintext_test' IDENTIFIED BY 'pwd';
--#
-- source: t/rewrite_general_log.test:186
ALTER USER plaintext_test IDENTIFIED BY '' REPLACE 'pwd';
--#
-- source: t/rewrite_general_log.test:191
DROP USER plaintext_test;
--#
-- source: t/rewrite_general_log.test:204
SELECT count(*)=6 or count(*)=9 FROM mysql.general_log WHERE argument LIKE '%plaintext_test%' or argument like '%789%';
--#
-- source: t/rewrite_general_log.test:207
DROP TABLE test_log;
--#
-- source: t/rewrite_slow_log.test:21
SET @old_long_query_time=     @@global.long_query_time;
--#
-- source: t/rewrite_slow_log.test:36
CREATE USER test_user2 IDENTIFIED BY 'azundris2';
--#
-- source: t/rewrite_slow_log.test:38
SET SESSION long_query_time = 0;
--#
-- source: t/rewrite_slow_log.test:40
ALTER USER test_user2 IDENTIFIED BY 'azundris2' REPLACE 'azundris2';
--#
-- source: t/rewrite_slow_log.test:49
CHANGE REPLICATION SOURCE TO SOURCE_PASSWORD='azundris3',
  SOURCE_BIND = 'eth4n',
  SOURCE_TLS_CIPHERSUITES = ''
  FOR CHANNEL 'chan_jackie';
--#
-- source: t/rewrite_slow_log.test:70
CREATE USER 'test_user4'@'localhost';
--#
-- source: t/rewrite_slow_log.test:74
SET SESSION long_query_time=  @old_long_query_time;
--#
-- source: t/rewrite_slow_log.test:84
CREATE TABLE test_log (sql_text TEXT);
--#
-- source: t/rewrite_slow_log.test:91
SELECT sql_text FROM test_log WHERE sql_text LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_slow_log.test:94
SELECT sql_text FROM mysql.slow_log WHERE sql_text LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_slow_log.test:98
SELECT count(*)=1 OR count(*)=2 FROM mysql.slow_log WHERE sql_text LIKE '%REPLACE%';
--#
-- source: t/rewrite_slow_log.test:101
SELECT count(*)=1 OR count(*)=2 FROM test_log WHERE sql_text LIKE 'CREATE USER %' AND sql_text LIKE '%<secret>%';
--#
-- source: t/rewrite_slow_log.test:102
SELECT sql_text FROM test_log WHERE sql_text LIKE 'CHANGE REPLICATION SOURCE TO SOURCE_BIND %';
--#
-- source: t/rewrite_slow_log.test:103
SELECT count(*) FROM test_log WHERE sql_text LIKE 'SET PASSWORD %' AND sql_text LIKE '%<secret>%';
--#
-- source: t/rewrite_slow_log.test:105
SELECT count(*)=1 OR count(*)=2 FROM mysql.slow_log WHERE sql_text LIKE 'CREATE USER %' AND sql_text LIKE '%<secret>%';
--#
-- source: t/rewrite_slow_log.test:132
DROP USER u16467055;
--#
-- source: t/roles-admin.test:3
CREATE ROLE `admin-db1`;
--#
-- source: t/roles-admin.test:4
CREATE ROLE `admin-db2`;
--#
-- source: t/roles-admin.test:5
CREATE ROLE `admin-db1t1`;
--#
-- source: t/roles-admin.test:6
CREATE ROLE `admin-db2t1`;
--#
-- source: t/roles-admin.test:7
CREATE ROLE `app-updater`;
--#
-- source: t/roles-admin.test:9
CREATE USER `app-middleware-db1`@`localhost` IDENTIFIED BY 'foo';
--#
-- source: t/roles-admin.test:10
CREATE USER `app-middleware-db2`@`localhost` IDENTIFIED BY 'foo';
--#
-- source: t/roles-admin.test:11
CREATE USER `app`@`localhost` IDENTIFIED BY 'foo';
--#
-- source: t/roles-admin.test:13
GRANT `admin-db1` TO `app-middleware-db1`@`localhost`;
--#
-- source: t/roles-admin.test:14
GRANT `admin-db2` TO `app-middleware-db2`@`localhost`;
--#
-- source: t/roles-admin.test:15
GRANT `app-updater` TO `app-middleware-db1`@`localhost`;
--#
-- source: t/roles-admin.test:20
CREATE TABLE db1.t1 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:21
CREATE TABLE db1.t2 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:22
CREATE TABLE db2.t1 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:23
CREATE TABLE db2.t2 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:26
GRANT `admin-db2t1` TO `admin-db1`;
--#
-- source: t/roles-admin.test:27
GRANT `admin-db1t1` TO `admin-db2`;
--#
-- source: t/roles-admin.test:29
GRANT `admin-db1t1` TO `admin-db1` WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:31
GRANT SELECT, UPDATE, CREATE, DROP, INSERT, DELETE ON db1.* TO `admin-db1`;
--#
-- source: t/roles-admin.test:32
GRANT SELECT, UPDATE, CREATE, DROP, INSERT, DELETE ON db2.* TO `admin-db2`;
--#
-- source: t/roles-admin.test:33
GRANT SELECT, UPDATE, CREATE, DROP, INSERT, DELETE ON db1.t1 TO `admin-db1t1`;
--#
-- source: t/roles-admin.test:34
GRANT SELECT, UPDATE, CREATE, DROP, INSERT, DELETE ON db2.t1 TO `admin-db2t1`;
--#
-- source: t/roles-admin.test:37
SET ROLE `admin-db1`;
--#
-- source: t/roles-admin.test:41
INSERT INTO db1.t1 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:42
INSERT INTO db1.t2 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:43
INSERT INTO db2.t1 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:46
SELECT * FROM db1.t2;
--#
-- source: t/roles-admin.test:47
SELECT * FROM db2.t1;
--#
-- source: t/roles-admin.test:49
GRANT `admin-db1t1` TO `app`@`localhost`;
--#
-- source: t/roles-admin.test:52
GRANT r1 TO `app-middleware-db1`@`localhost` WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:59
SHOW GRANTS FOR CURRENT_USER() USING `admin-db1`;
--#
-- source: t/roles-admin.test:63
INSERT INTO db2.t2 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:65
SELECT * FROM db2.t2;
--#
-- source: t/roles-admin.test:67
GRANT `admin-db2t1` TO `app`@`localhost`;
--#
-- source: t/roles-admin.test:77
SET ROLE `admin-db1t1`;
--#
-- source: t/roles-admin.test:83
GRANT `admin-db1t1` TO `app-middleware-db2`@`localhost`;
--#
-- source: t/roles-admin.test:86
SELECT ExtractValue(ROLES_GRAPHML(),'count(//node)') as num_nodes;
--#
-- source: t/roles-admin.test:87
SELECT ExtractValue(ROLES_GRAPHML(),'count(//edge)') as num_edges;
--#
-- source: t/roles-admin.test:93
GRANT `admin-db1t1` TO `app`@`localhost` WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:97
SET ROLE ALL;
--#
-- source: t/roles-admin.test:103
REVOKE `admin-db1t1` FROM `app-middleware-db2`@`localhost`;
--#
-- source: t/roles-admin.test:109
REVOKE `admin-db1t1` FROM `app`@`localhost`;
--#
-- source: t/roles-admin.test:128
DROP ROLE `admin-db1`;
--#
-- source: t/roles-admin.test:129
DROP ROLE `admin-db2`;
--#
-- source: t/roles-admin.test:130
DROP ROLE `admin-db1t1`;
--#
-- source: t/roles-admin.test:131
DROP ROLE `admin-db2t1`;
--#
-- source: t/roles-admin.test:132
DROP ROLE `app-updater`;
--#
-- source: t/roles-admin.test:133
DROP USER `app-middleware-db1`@`localhost`;
--#
-- source: t/roles-admin.test:134
DROP USER `app-middleware-db2`@`localhost`;
--#
-- source: t/roles-admin.test:135
DROP USER `app`@`localhost`;
--#
-- source: t/roles-admin.test:146
GRANT CREATE ON db1.* TO r1 WITH GRANT OPTION;
--#
-- source: t/roles-admin.test:151
GRANT CREATE ON db1.* TO u2@localhost;
--#
-- source: t/roles-admin.test:162
SELECT user,host FROM mysql.user;
--#
-- source: t/roles-admin.test:167
CREATE ROLE r1, r2;
--#
-- source: t/roles-admin.test:169
GRANT CREATE ON test.* TO r1;
--#
-- source: t/roles-admin.test:170
GRANT DROP ON test.* TO r2;
--#
-- source: t/roles-admin.test:171
GRANT r1 TO u1@localhost WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:172
GRANT r2 TO u1@localhost;
--#
-- source: t/roles-admin.test:179
GRANT r1 TO u2@localhost WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:181
GRANT r2 TO u2@localhost WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:188
CREATE USER u3@localhost IDENTIFIED BY 'foo';
--#
-- source: t/roles-admin.test:189
CREATE ROLE role_admin, arbitrary_role;
--#
-- source: t/roles-admin.test:190
GRANT ROLE_ADMIN ON *.* TO role_admin;
--#
-- source: t/roles-admin.test:191
GRANT role_admin TO u3@localhost;
--#
-- source: t/roles-admin.test:194
SET ROLE role_admin;
--#
-- source: t/roles-admin.test:195
GRANT arbitrary_role TO u1@localhost;
--#
-- source: t/roles-admin.test:198
GRANT r1 TO u3@localhost;
--#
-- source: t/roles-admin.test:203
GRANT SELECT ON *.* TO u3@localhost;
--#
-- source: t/roles-admin.test:206
DROP USER u1@localhost, u2@localhost, u3@localhost;
--#
-- source: t/roles-admin.test:207
DROP ROLE r1,r2,role_admin,arbitrary_role;
--#
-- source: t/roles-admin.test:212
CREATE USER `u1`@`%` IDENTIFIED BY 'foo';
--#
-- source: t/roles-admin.test:213
CREATE USER `u2`@`%` IDENTIFIED BY 'foo';
--#
-- source: t/roles-admin.test:214
CREATE ROLE r1, r2, r3;
--#
-- source: t/roles-admin.test:215
GRANT r2 TO r1;
--#
-- source: t/roles-admin.test:217
GRANT r2 TO u1;
--#
-- source: t/roles-admin.test:222
SET ROLE all;
--#
-- source: t/roles-admin.test:226
GRANT r2 TO u2;
--#
-- source: t/roles-admin.test:232
GRANT r3 TO r2 WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:239
GRANT r3 to u2;
--#
-- source: t/roles-admin.test:252
SET ROLE r3;
--#
-- source: t/roles-admin.test:254
GRANT r3 TO u1 WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:264
GRANT r3 TO u2 WITH ADMIN OPTION;
--#
-- source: t/roles-admin.test:278
DROP ROLE r1,r2,r3;
--#
-- source: t/roles-ddl.test:7
GRANT CREATE ON *.* TO r1;
--#
-- source: t/roles-ddl.test:22
REVOKE CREATE ON *.* FROM r1;
--#
-- source: t/roles-ddl.test:23
GRANT CREATE ON db1.* TO r1;
--#
-- source: t/roles-ddl.test:29
CREATE TABLE db2.test (c1 int);
--#
-- source: t/roles-ddl.test:34
GRANT CREATE, DROP, INSERT ON db2.* TO r1;
--#
-- source: t/roles-ddl.test:37
CREATE TABLE db2.t1 (c1 INT);
--#
-- source: t/roles-ddl.test:38
DROP TABLE db2.t1;
--#
-- source: t/roles-ddl.test:40
INSERT INTO db2.t1 VALUES (1),(2),(3);
--#
-- source: t/roles-ddl.test:46
SELECT c1 FROM db2.t1;
--#
-- source: t/roles-ddl.test:48
UPDATE db2.t1 SET c1=1;
--#
-- source: t/roles-ddl.test:59
SHOW STATUS LIKE '%Acl_cache%';
--#
-- source: t/roles-sp-case.test:8
CREATE USER b30896461_test1@localhost;
--#
-- source: t/roles-sp-case.test:9
CREATE USER b30896461_test2@localhost;
--#
-- source: t/roles-sp-case.test:11
CREATE SCHEMA `B30896461`;
--#
-- source: t/roles-sp-case.test:15
GRANT b30896461_test1@localhost TO b30896461_test2@localhost;
--#
-- source: t/roles-sp-case.test:16
GRANT EXECUTE ON FUNCTION `B30896461`.`testFn` TO b30896461_test1@localhost;
--#
-- source: t/roles-sp-case.test:17
GRANT SELECT ON test.* TO b30896461_test1@localhost;
--#
-- source: t/roles-sp-case.test:18
GRANT SELECT ON test.* TO b30896461_test2@localhost;
--#
-- source: t/roles-sp-case.test:77
DROP USER b30896461_test1@localhost, b30896461_test2@localhost;
--#
-- source: t/roles-sp-case.test:78
DROP SCHEMA `B30896461`;
--#
-- source: t/roles-sp.test:7
CREATE TABLE db1.t1 (c1 int);
--#
-- source: t/roles-sp.test:8
CREATE TABLE db1.t2 (c1 int);
--#
-- source: t/roles-sp.test:9
CREATE TABLE db2.t1 (c1 int);
--#
-- source: t/roles-sp.test:10
CREATE TABLE db2.t2 (c1 int);
--#
-- source: t/roles-sp.test:13
CREATE PROCEDURE db1.sp1()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE db2.sp1()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db2.t1;
END//
CREATE PROCEDURE test.sp1()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE db1.sp2()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t2;
END//
CREATE PROCEDURE db1.sp3()
SQL SECURITY INVOKER
BEGIN
  SELECT * FROM db1.t2;
END//
DELIMITER ;//


--echo ++ Test global level privileges
GRANT EXECUTE ON *.* TO r1;
SHOW GRANTS FOR u1@localhost USING r1;

connect(con1, localhost, u1, foo, test);
SET ROLE r1;
--echo ++ Positive test
CALL db1.sp1();

--echo ++ Negative test
--error ER_TABLEACCESS_DENIED_ERROR
CALL db1.sp3();

--echo ++ Test revoke
connection default;
REVOKE EXECUTE ON *.* FROM r1;
SHOW GRANTS FOR u1@localhost USING r1;
connection con1;
SET ROLE r1;
--error ER_PROCACCESS_DENIED_ERROR
CALL db1.sp1();

--echo ++ Test schema level privileges
connection default;
GRANT EXECUTE ON db1.* TO r1;
SHOW GRANTS FOR u1@localhost USING r1;
connection con1;

--echo ++ Positive test
CALL db1.sp1();
CALL db1.sp2();

--echo ++ Negative test
--error ER_PROCACCESS_DENIED_ERROR
CALL db2.sp1();
--error ER_TABLEACCESS_DENIED_ERROR
CALL db1.sp3();

connection default;
REVOKE EXECUTE ON db1.* FROM r1;

--echo ++ Test routine level privileges
GRANT EXECUTE ON PROCEDURE db1.sp1 TO r1;
connection con1;

--echo ++ Positive test
CALL db1.sp1();

--echo ++ Negative test
--error ER_PROCACCESS_DENIED_ERROR
CALL db1.sp2();
--error ER_PROCACCESS_DENIED_ERROR
CALL db2.sp1();
--error ER_PROCACCESS_DENIED_ERROR
CALL db1.sp3();

--echo ++ Test Security invoker model
connection default;
GRANT EXECUTE, SELECT ON db1.* TO r1;
connection con1;

--echo ++ Positive test
CALL db1.sp3();

connection default;
--echo 
--echo 
--echo 
CREATE SCHEMA world;
USE world;
CREATE PROCEDURE world.proc_empty() BEGIN END;
CREATE FUNCTION world.func_plusone(i int) RETURNS INT DETERMINISTIC RETURN i+1;
CREATE FUNCTION world.func_plustwo(i int) RETURNS INT DETERMINISTIC RETURN i+2;
CREATE ROLE r_worldrou;
GRANT EXECUTE ON PROCEDURE world.proc_empty TO r_worldrou;
GRANT EXECUTE ON FUNCTION world.func_plusone TO r_worldrou;
CREATE USER u_worldrou@localhost IDENTIFIED BY 'xxx' DEFAULT ROLE r_worldrou;
SHOW GRANTS FOR u_worldrou@localhost USING r_worldrou;

connect(con_world,localhost,u_worldrou,xxx,world);
SELECT CURRENT_ROLE();
CALL world.proc_empty();
SELECT world.func_plusone(1);
--error ER_PROCACCESS_DENIED_ERROR
SELECT world.func_plustwo(1);

connection default;
disconnect con_world;
DROP SCHEMA world;
DROP ROLE r_worldrou;
DROP USER u_worldrou@localhost;


--echo ++ Clean up
connection default;
DROP DATABASE db1;
DROP DATABASE db2;
DROP USER u1@localhost;
DROP ROLE r1;
DROP PROCEDURE test.sp1;
disconnect con1;
--#
-- source: t/roles-upgrade.test:7
CALL mtr.add_suppression("ACL table mysql.role_edges missing. Some operations may fail.");
--#
-- source: t/roles-upgrade.test:8
CALL mtr.add_suppression("ACL table mysql.default_roles missing. Some operations may fail.");
--#
-- source: t/roles-upgrade.test:10
DROP TABLE mysql.role_edges;
--#
-- source: t/roles-upgrade.test:11
DROP TABLE mysql.default_roles;
--#
-- source: t/roles-upgrade.test:48
SHOW CREATE TABLE mysql.role_edges;
--#
-- source: t/roles-upgrade.test:49
SHOW CREATE TABLE mysql.default_roles;
--#
-- source: t/roles-upgrade.test:54
GRANT r1 to u1;
--#
-- source: t/roles-upgrade.test:55
CREATE TABLE test.t1(c1 int);
--#
-- source: t/roles-view.test:5
GRANT CREATE ON db1.* TO u1@localhost;
--#
-- source: t/roles-view.test:7
SHOW STATUS LIKE '%acl_cache%';
--#
-- source: t/roles-view.test:13
CREATE SQL SECURITY DEFINER VIEW db1.v1 AS SELECT * FROM db1.t1;
--#
-- source: t/roles-view.test:14
CREATE SQL SECURITY DEFINER VIEW db2.v1 AS SELECT * FROM db2.t1;
--#
-- source: t/roles-view.test:15
CREATE SQL SECURITY DEFINER VIEW db1.v2 AS SELECT * FROM db1.t1;
--#
-- source: t/roles-view.test:16
CREATE SQL SECURITY INVOKER VIEW db1.v4 AS SELECT * FROM db2.t2;
--#
-- source: t/roles-view.test:26
SELECT * FROM db2.v1;
--#
-- source: t/roles-view.test:27
SELECT * FROM v4;
--#
-- source: t/roles-view.test:31
REVOKE SELECT ON *.* FROM r1;
--#
-- source: t/roles-view.test:40
GRANT SELECT ON db1.* TO r1;
--#
-- source: t/roles-view.test:56
REVOKE SELECT ON db1.* FROM r1;
--#
-- source: t/roles-view.test:59
GRANT SELECT ON db1.v1 TO r1;
--#
-- source: t/roles-view.test:76
GRANT SELECT ON db2.* TO r1;
--#
-- source: t/roles-view.test:78
GRANT CREATE VIEW ON db1.* TO r1;
--#
-- source: t/roles-view.test:88
CREATE SQL SECURITY DEFINER VIEW db1.v5 AS SELECT * FROM db2.t1;
--#
-- source: t/roles-view.test:92
SELECT * FROM v5;
--#
-- source: t/roles-view.test:99
CREATE USER u2@localhost IDENTIFIED BY 'oof';
--#
-- source: t/roles-view.test:100
GRANT SELECT ON db1.* TO u2@localhost;
--#
-- source: t/roles-view.test:105
SELECT * FROM db1.v5;
--#
-- source: t/roles-view.test:106
SELECT * FROM db1.v2;
--#
-- source: t/roles-view.test:110
SELECT * FROM db1.v4;
--#
-- source: t/roles-view.test:112
REVOKE r1 FROM u1@localhost;
--#
-- source: t/roles-view.test:134
CREATE USER user_with_role@localhost;
--#
-- source: t/roles-view.test:135
CREATE ROLE test_role;
--#
-- source: t/roles-view.test:136
GRANT ALL on *.* TO test_role;
--#
-- source: t/roles-view.test:137
GRANT test_role TO user_with_role@localhost;
--#
-- source: t/roles-view.test:138
SET DEFAULT ROLE test_role TO user_with_role@localhost;
--#
-- source: t/roles-view.test:140
CREATE USER user_without_role@localhost;
--#
-- source: t/roles-view.test:141
GRANT ALL on *.* TO user_without_role@localhost;
--#
-- source: t/roles-view.test:152
SHOW FIELDS FROM v2;
--#
-- source: t/roles-view.test:158
CREATE VIEW v3 AS SELECT * FROM t2;
--#
-- source: t/roles-view.test:159
CREATE VIEW v4 AS SELECT * FROM v3;
--#
-- source: t/roles-view.test:162
SHOW FIELDS FROM v4;
--#
-- source: t/roles-view.test:163
DESCRIBE v4;
--#
-- source: t/roles-view.test:171
DROP VIEW v1, v2, v3, v4;
--#
-- source: t/roles-view.test:174
DROP USER user_without_role@localhost;
--#
-- source: t/roles-view.test:175
DROP USER user_with_role@localhost;
--#
-- source: t/roles-view.test:176
DROP ROLE test_role;
--#
-- source: t/roles-view.test:188
GRANT ALL on test.t1 TO test_role;
--#
-- source: t/roles-view.test:189
GRANT ALL on test.v1 TO test_role;
--#
-- source: t/roles-view.test:190
GRANT ALL on test.v2 TO test_role;
--#
-- source: t/roles-view.test:195
GRANT ALL on test.t2 TO user_without_role@localhost;
--#
-- source: t/roles-view.test:196
GRANT ALL on test.v3 TO user_without_role@localhost;
--#
-- source: t/roles-view.test:197
GRANT ALL on test.v4 TO user_without_role@localhost;
--#
-- source: t/roles.test:1
call mtr.add_suppression(".* Failed to activate default role .*");
--#
-- source: t/roles.test:5
CREATE ROLE role;
--#
-- source: t/roles.test:6
DROP ROLE role;
--#
-- source: t/roles.test:7
CREATE ROLE `ident with space`;
--#
-- source: t/roles.test:8
CREATE ROLE 'text string';
--#
-- source: t/roles.test:9
CREATE ROLE role@host;
--#
-- source: t/roles.test:10
DROP ROLE role@host;
--#
-- source: t/roles.test:11
CREATE ROLE 'role'@`host`;
--#
-- source: t/roles.test:12
CREATE ROLE IF NOT EXISTS 'role'@'host';
--#
-- source: t/roles.test:13
DROP ROLE 'role'@`host`;
--#
-- source: t/roles.test:14
CREATE ROLE `role`@host;
--#
-- source: t/roles.test:15
DROP ROLE `role`@host;
--#
-- source: t/roles.test:16
CREATE ROLE `role`@`host`;
--#
-- source: t/roles.test:17
DROP ROLE `role`@`host`;
--#
-- source: t/roles.test:18
CREATE ROLE role, role1, role2;
--#
-- source: t/roles.test:20
CREATE ROLE r1 IDENTIFIED BY 'test';
--#
-- source: t/roles.test:25
SELECT user,host, plugin,IF(account_locked = 'Y',"Account is locked","ERROR") FROM mysql.user u WHERE u.user NOT IN ('root', 'mysql.sys', 'mysql.session', 'mysql.infoschema');
--#
-- source: t/roles.test:29
CREATE ROLE IF NOT EXISTS role1, role2;
--#
-- source: t/roles.test:34
GRANT 'role' TO role1;
--#
-- source: t/roles.test:37
SELECT count_alloc - count_free FROM performance_schema.memory_summary_global_by_event_name WHERE event_name LIKE '%acl_map_cache';
--#
-- source: t/roles.test:38
CREATE USER user1, user2, user3@host3;
--#
-- source: t/roles.test:44
GRANT role1 TO user1;
--#
-- source: t/roles.test:47
CREATE ROLE role2@host2;
--#
-- source: t/roles.test:48
CREATE ROLE role3;
--#
-- source: t/roles.test:51
GRANT role1, `role2`@`host2`, role3 TO user1, user2, `user3`@`host3`;
--#
-- source: t/roles.test:61
GRANT sys_role TO user1;
--#
-- source: t/roles.test:64
CREATE USER joan;
--#
-- source: t/roles.test:65
CREATE USER sally;
--#
-- source: t/roles.test:66
CREATE ROLE engineering;
--#
-- source: t/roles.test:67
CREATE ROLE consultants;
--#
-- source: t/roles.test:68
CREATE ROLE qa;
--#
-- source: t/roles.test:69
GRANT engineering TO joan;
--#
-- source: t/roles.test:70
GRANT engineering TO sally;
--#
-- source: t/roles.test:71
GRANT engineering, consultants TO joan, sally;
--#
-- source: t/roles.test:72
GRANT qa TO consultants;
--#
-- source: t/roles.test:74
CREATE ROLE `engineering`@`US`;
--#
-- source: t/roles.test:75
CREATE ROLE `engineering`@`INDIA`;
--#
-- source: t/roles.test:76
GRANT `engineering`@`US` TO `engineering`@`INDIA`;
--#
-- source: t/roles.test:78
CREATE ROLE `wp_administrators`;
--#
-- source: t/roles.test:79
CREATE USER `joe`@`localhost`;
--#
-- source: t/roles.test:82
GRANT wp_administrators TO joe@localhost WITH ADMIN OPTION;
--#
-- source: t/roles.test:83
GRANT SELECT ON test.* TO wp_administrators;
--#
-- source: t/roles.test:88
GRANT engineering ON *.*, SUPER ON *.* TO joan, sally;
--#
-- source: t/roles.test:91
GRANT SUPER, engineering ON *.* TO joan, sally;
--#
-- source: t/roles.test:93
GRANT engineering,SELECT ON *.* TO joan;
--#
-- source: t/roles.test:96
REVOKE engineering ON *.* FROM joan, sally;
--#
-- source: t/roles.test:97
REVOKE wp_administrators, engineering ON *.* FROM joan, sally;
--#
-- source: t/roles.test:100
GRANT 'role',engineering TO current_user();
--#
-- source: t/roles.test:102
SET ROLE 'role';
--#
-- source: t/roles.test:108
SET ROLE role1, role2;
--#
-- source: t/roles.test:110
SET ROLE `role`;
--#
-- source: t/roles.test:120
SET ROLE none;
--#
-- source: t/roles.test:124
SET ROLE engineering, 'role';
--#
-- source: t/roles.test:136
SET ROLE ALL EXCEPT role1;
--#
-- source: t/roles.test:140
GRANT role1 TO current_user();
--#
-- source: t/roles.test:148
REVOKE 'role' FROM role1;
--#
-- source: t/roles.test:149
REVOKE role1, `role2`@`host2`, role3 FROM user1, user2, `user3`@`host3`;
--#
-- source: t/roles.test:152
REVOKE engineering_role FROM foo@localhost;
--#
-- source: t/roles.test:155
REVOKE engineering FROM managers;
--#
-- source: t/roles.test:156
REVOKE engineering FROM joan;
--#
-- source: t/roles.test:157
REVOKE engineering, role1 FROM root@localhost;
--#
-- source: t/roles.test:170
DROP ROLE 'role';
--#
-- source: t/roles.test:172
DROP ROLE IF EXISTS 'role';
--#
-- source: t/roles.test:173
DROP ROLE IF EXISTS role1, role2;
--#
-- source: t/roles.test:174
DROP ROLE IF EXISTS `role`, `role`@`host`;
--#
-- source: t/roles.test:189
ALTER USER `joe`@`localhost` DEFAULT ROLE wp_administrators;
--#
-- source: t/roles.test:192
ALTER USER `joe`@`localhost` DEFAULT ROLE wp_administrators,engineering;
--#
-- source: t/roles.test:197
ALTER USER CURRENT_USER() DEFAULT ROLE NONE;
--#
-- source: t/roles.test:207
SHOW GRANTS FOR `wp_administrators`;
--#
-- source: t/roles.test:208
SHOW GRANTS FOR `joe`@`localhost`;
--#
-- source: t/roles.test:209
SHOW GRANTS FOR `joe`@`localhost` USING wp_administrators;
--#
-- source: t/roles.test:211
SHOW GRANTS FOR `joe`@`localhost` USING role1;
--#
-- source: t/roles.test:212
GRANT engineering TO joe@localhost;
--#
-- source: t/roles.test:213
GRANT UPDATE ON test.* TO engineering;
--#
-- source: t/roles.test:214
SHOW GRANTS FOR `joe`@`localhost` USING engineering;
--#
-- source: t/roles.test:216
GRANT consultants TO engineering WITH ADMIN OPTION;
--#
-- source: t/roles.test:217
CREATE TABLE t_external (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles.test:218
GRANT UPDATE(c1,c3), INSERT(c1) ON test.t_external TO consultants;
--#
-- source: t/roles.test:220
SHOW GRANTS FOR sally USING engineering, consultants;
--#
-- source: t/roles.test:221
REVOKE consultants from engineering;
--#
-- source: t/roles.test:223
SHOW GRANTS FOR sally USING consultants;
--#
-- source: t/roles.test:224
SHOW GRANTS FOR sally USING engineering;
--#
-- source: t/roles.test:225
REVOKE engineering FROM sally;
--#
-- source: t/roles.test:230
GRANT consultants TO sally WITH ADMIN OPTION;
--#
-- source: t/roles.test:235
DROP ROLE engineering;
--#
-- source: t/roles.test:240
SELECT IF(USER='joe' AND HOST='localhost' and DEFAULT_ROLE_USER='wp_administrators', "ALL OK", "ERROR! WRONG DEFAULT ROLE!") AS Default_roles_check FROM mysql.default_roles;
--#
-- source: t/roles.test:242
ALTER USER joe@localhost IDENTIFIED BY 'joe';
--#
-- source: t/roles.test:243
CREATE ROLE `replication`;
--#
-- source: t/roles.test:244
GRANT `replication` TO joe@localhost;
--#
-- source: t/roles.test:245
GRANT UPDATE ON test.* TO `replication`;
--#
-- source: t/roles.test:246
GRANT SELECT ON test.t_external TO `replication`;
--#
-- source: t/roles.test:247
CREATE ROLE delete_stuff_privilege;
--#
-- source: t/roles.test:248
GRANT DELETE ON test.t_external TO delete_stuff_privilege;
--#
-- source: t/roles.test:249
GRANT delete_stuff_privilege TO `replication`;
--#
-- source: t/roles.test:259
SHOW GRANTS FOR current_user() USING `replication`;
--#
-- source: t/roles.test:260
SHOW GRANTS FOR `joe`@`localhost` USING `replication`;
--#
-- source: t/roles.test:262
SHOW GRANTS FOR `root`@`localhost` USING `replication`;
--#
-- source: t/roles.test:266
DROP ROLE `replication`;
--#
-- source: t/roles.test:267
DROP ROLE `delete_stuff_privilege`;
--#
-- source: t/roles.test:268
DROP ROLE consultants;
--#
-- source: t/roles.test:269
DROP ROLE `ident with space`;
--#
-- source: t/roles.test:270
DROP ROLE joan;
--#
-- source: t/roles.test:271
DROP ROLE role3;
--#
-- source: t/roles.test:272
DROP ROLE qa;
--#
-- source: t/roles.test:273
DROP ROLE sally;
--#
-- source: t/roles.test:274
DROP ROLE `text string`;
--#
-- source: t/roles.test:275
DROP ROLE user1;
--#
-- source: t/roles.test:276
DROP ROLE user2;
--#
-- source: t/roles.test:277
DROP ROLE wp_administrators;
--#
-- source: t/roles.test:278
SELECT user, host from mysql.user where user='role';
--#
-- source: t/roles.test:279
DROP ROLE role2@host2;
--#
-- source: t/roles.test:280
DROP ROLE user3@host3;
--#
-- source: t/roles.test:281
DROP ROLE engineering@india;
--#
-- source: t/roles.test:282
DROP ROLE engineering@us;
--#
-- source: t/roles.test:283
DROP ROLE joe@localhost;
--#
-- source: t/roles.test:287
SELECT IF (COUNT(*) > 0, "ERROR! There shouldn't be any edges in the table", "ALL OK!") AS health_check FROM mysql.role_edges;
--#
-- source: t/roles.test:288
DROP TABLE t_external;
--#
-- source: t/roles.test:293
CREATE ROLE maintenance_admin;
--#
-- source: t/roles.test:294
CREATE ROLE user_admin;
--#
-- source: t/roles.test:295
CREATE ROLE security_admin;
--#
-- source: t/roles.test:296
CREATE ROLE schema_admin;
--#
-- source: t/roles.test:297
CREATE ROLE schema_designer;
--#
-- source: t/roles.test:298
CREATE ROLE db_admin;
--#
-- source: t/roles.test:299
CREATE ROLE replication_admin;
--#
-- source: t/roles.test:300
CREATE ROLE backup_admin;
--#
-- source: t/roles.test:301
CREATE ROLE process_admin;
--#
-- source: t/roles.test:302
CREATE ROLE monitor_admin;
--#
-- source: t/roles.test:303
GRANT schema_designer TO schema_admin;
--#
-- source: t/roles.test:304
GRANT user_admin TO security_admin;
--#
-- source: t/roles.test:305
GRANT monitor_admin TO security_admin;
--#
-- source: t/roles.test:306
GRANT replication_admin TO db_admin;
--#
-- source: t/roles.test:307
GRANT backup_admin TO db_admin;
--#
-- source: t/roles.test:308
GRANT schema_admin TO db_admin;
--#
-- source: t/roles.test:309
GRANT security_admin TO process_admin;
--#
-- source: t/roles.test:312
GRANT no_such_grant TO user_admin;
--#
-- source: t/roles.test:314
GRANT CREATE USER ON *.* TO user_admin;
--#
-- source: t/roles.test:316
GRANT UPDATE,INSERT,DELETE ON mysql.user TO security_admin;
--#
-- source: t/roles.test:317
GRANT UPDATE,INSERT,DELETE ON mysql.db TO security_admin;
--#
-- source: t/roles.test:318
GRANT UPDATE,INSERT,DELETE ON mysql.proxies_priv TO security_admin WITH GRANT OPTION;
--#
-- source: t/roles.test:319
GRANT UPDATE,INSERT,DELETE ON mysql.role_edges TO security_admin;
--#
-- source: t/roles.test:321
GRANT CREATE,INSERT,DELETE ON *.* TO schema_designer;
--#
-- source: t/roles.test:322
GRANT UPDATE ON test.* TO schema_designer;
--#
-- source: t/roles.test:323
GRANT DROP ON *.* TO schema_admin;
--#
-- source: t/roles.test:325
CREATE USER `joe_schema_designer`@`localhost` IDENTIFIED BY 'schmoo';
--#
-- source: t/roles.test:326
GRANT `schema_designer` TO `joe_schema_designer`@`localhost`;
--#
-- source: t/roles.test:327
GRANT `schema_admin` TO `joe_schema_designer`@`localhost`;
--#
-- source: t/roles.test:328
ALTER USER `joe_schema_designer`@`localhost` DEFAULT ROLE `schema_designer`;
--#
-- source: t/roles.test:329
SHOW GRANTS FOR 'joe_schema_designer'@'localhost' USING 'schema_designer';
--#
-- source: t/roles.test:337
UPDATE t1 SET c1=1;
--#
-- source: t/roles.test:348
DROP DATABASE joes;
--#
-- source: t/roles.test:350
SET ROLE `schema_admin`;
--#
-- source: t/roles.test:353
CREATE DATABASE joes;
--#
-- source: t/roles.test:356
CREATE TABLE joes.t1 (c1 INT);
--#
-- source: t/roles.test:357
DROP TABLE joes.t1;
--#
-- source: t/roles.test:361
SELECT * FROM mysql.user;
--#
-- source: t/roles.test:375
CREATE TABLE db1.t1 (c1 int, c2 int);
--#
-- source: t/roles.test:377
GRANT SELECT ON db1.t1 TO backup_admin;
--#
-- source: t/roles.test:378
GRANT UPDATE(c2) ON db1.t1 TO backup_admin;
--#
-- source: t/roles.test:381
INSERT INTO db1.t1 VALUES (1,2),(3,4);
--#
-- source: t/roles.test:382
INSERT INTO db1.t2 VALUES (1),(2),(3),(4);
--#
-- source: t/roles.test:383
GRANT db_admin to joe_schema_designer@localhost;
--#
-- source: t/roles.test:384
SHOW GRANTS FOR 'joe_schema_designer'@'localhost' USING 'db_admin';
--#
-- source: t/roles.test:390
SET ROLE db_admin;
--#
-- source: t/roles.test:393
UPDATE db1.t1 SET c1=1;
--#
-- source: t/roles.test:394
UPDATE db1.t1 SET c2=1;
--#
-- source: t/roles.test:405
CREATE PROCEDURE db1.sp1()
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE test.sp1()
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE db1.sp2()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t2;
END//
DELIMITER ;//
GRANT EXECUTE ON PROCEDURE db1.sp1 TO `db_admin`;
GRANT EXECUTE ON PROCEDURE db1.sp2 TO `db_admin`;
connection con2;
SHOW GRANTS FOR CURRENT_USER() USING `db_admin`;
CALL db1.sp1();
--error ER_PROCACCESS_DENIED_ERROR
CALL test.sp1();

connection default;
SHOW STATUS LIKE '%acl_cache%';
--echo ++ Set schema level execution privilege
GRANT EXECUTE ON test.* TO 'joe_schema_designer'@'localhost';
connection con2;
SET ROLE db_admin;
SELECT CURRENT_ROLE();
SHOW GRANTS FOR CURRENT_USER() USING db_admin;
CALL db1.sp1();
CALL test.sp1();
CALL db1.sp2();
SHOW STATUS LIKE '%acl_cache%';

connection con4;
SET ROLE db_admin;
connection con5;
SET ROLE db_admin;
SHOW STATUS LIKE '%acl_cache%';

--echo ++ Flushing and reloading privileges shouldn't break the server
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
FLUSH PRIVILEGES;
connection default;
FLUSH PRIVILEGES;

SELECT * FROM mysql.role_edges;
SELECT * FROM mysql.default_roles;

DROP DATABASE db1;
DROP PROCEDURE test.sp1;
SELECT user,host FROM mysql.user WHERE user NOT IN ('root', 'mysql.sys', 'mysql.session', 'mysql.infoschema');
DROP ROLE maintenance_admin;
DROP ROLE user_admin;
DROP ROLE security_admin;
DROP ROLE schema_admin;
DROP ROLE schema_designer;
DROP ROLE db_admin;
DROP ROLE replication_admin;
DROP ROLE backup_admin;
DROP ROLE process_admin;
DROP ROLE monitor_admin;
DROP USER `joe_schema_designer`@`localhost`;
disconnect con1;
disconnect con2;
disconnect con3;
disconnect con4;
disconnect con5;
SHOW STATUS LIKE '%acl_cache%';
SELECT count_alloc - count_free FROM performance_schema.memory_summary_global_by_event_name WHERE event_name LIKE '%acl_map_cache';
#
# Make sure we're using CURRENT_USER for host names

CREATE ROLE r1;
CREATE USER `u1`@`%` IDENTIFIED BY 'foo';
SHOW GRANTS FOR u1@`%`;
GRANT SELECT ON *.* TO r1;
GRANT r1 TO u1@`%`;
SHOW GRANTS FOR u1@`%` USING r1;
connect(con1, localhost, u1, foo, test);
SET ROLE r1;
connection default;
disconnect con1;
DROP USER `u1`@`%`;
DROP ROLE r1;

--echo 
--echo 
--echo 
CREATE USER hoho@localhost IDENTIFIED BY 'foo';
CREATE DATABASE haha;
CREATE ROLE rr;
GRANT rr TO hoho@localhost;
connect(con1, localhost, hoho, foo, test);
--echo ** Connecting as hoho@localhost
--error ER_DBACCESS_DENIED_ERROR
USE haha;
SET  ROLE rr;
--error ER_DBACCESS_DENIED_ERROR
USE haha;
connection default;
--echo ** continue as root
GRANT ALL ON haha.* TO hoho@localhost;
connection con1;
--echo ** continue as hoho@localhost
USE haha;
connection default;
--echo ** done
disconnect con1;
DROP USER hoho@localhost;
DROP ROLE rr;
DROP DATABASE haha;

--echo 
--echo 
--echo 
CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
CREATE ROLE r2;
CREATE ROLE r3;
CREATE ROLE r4;
CREATE ROLE r5;
CREATE ROLE r6;
CREATE ROLE r7;
CREATE ROLE r8;
CREATE ROLE r9;
CREATE ROLE r10;

GRANT r1,r2,r3,r4,r5,r6,r7,r8,r9,r10 TO u1@localhost;
GRANT SELECT ON *.* TO r1;
SELECT * FROM mysql.default_roles;
ALTER USER u1@localhost DEFAULT ROLE ALL;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
ALTER USER u1@localhost DEFAULT ROLE NONE;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
ALTER USER u1@localhost DEFAULT ROLE ALL;
connect(con1, localhost, u1, foo, test);
SELECT CURRENT_ROLE();
SET DEFAULT ROLE NONE TO 'u1'@'localhost';
connection default;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
connection con1;
SET DEFAULT ROLE ALL TO u1@localhost;
connection default;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
disconnect con1;
DROP USER u1@localhost;
DROP ROLE r1;
DROP ROLE r2;
DROP ROLE r3;
DROP ROLE r4;
DROP ROLE r5;
DROP ROLE r6;
DROP ROLE r7;
DROP ROLE r8;
DROP ROLE r9;
DROP ROLE r10;





SHOW PRIVILEGES;




CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 TO u1@localhost;
GRANT USAGE ON *.* TO u1@localhost;
GRANT CREATE ROLE, DROP ROLE ON *.* TO r1;
GRANT SELECT ON test.* TO r1;
ALTER USER u1@localhost DEFAULT ROLE r1;
connect(con1, localhost, u1, foo, test);
CREATE ROLE r2;
DROP ROLE r2;
SET ROLE NONE;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
CREATE ROLE r2;
connection default;
disconnect con1;
DROP ROLE r1;
DROP USER u1@localhost;




CREATE USER u1@localhost IDENTIFIED BY 'foo';
GRANT SELECT ON test.* TO u1@localhost;
CREATE USER r1;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE r1;
GRANT r1 TO u1@localhost;
ALTER USER u1@localhost DEFAULT ROLE r1;
GRANT UPDATE ON *.* TO r1;
SELECT * FROM mysql.default_roles;
SHOW GRANTS FOR u1@localhost;

connect(con1, localhost, u1, foo, test);
--echo ++ Shows default r1.
SELECT CURRENT_ROLE();
--echo ++ charset should be utf8mb3
SELECT CHARSET(CURRENT_ROLE());
SET ROLE DEFAULT;
SELECT CURRENT_ROLE();
SET ROLE DEFAULT;
SELECT CURRENT_ROLE();
connection default;
REVOKE r1 FROM u1@localhost;
disconnect con1;
connect(con1, localhost, u1, foo, test);
--echo ++ Default role is r1 but this isn't granted.
SELECT CURRENT_ROLE();
--echo ++ Only global select on test.* should be active and none from r1
SHOW GRANTS;
connection default;
DROP USER u1@localhost, r1;
disconnect con1;
#
# A user shouldn't be denied access to a database for which he has


CREATE DATABASE other;
USE other;
CREATE TABLE t1(a int);
INSERT INTO t1 VALUES (7);
CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE USER r1;
GRANT SELECT ON other.t1 TO r1;
GRANT r1 TO u1@localhost;
ALTER USER u1@localhost DEFAULT ROLE r1;

GRANT SELECT ON test.* TO u1@localhost;

connect(con1, localhost, u1, foo, test);
--echo 
USE other;
SELECT * FROM other.t1;
connection default;
GRANT SELECT ON other.t1 TO u1@localhost;

connection con1;
use other;



--error ER_ROLE_NOT_GRANTED
SET ROLE `no such role`;
--error ER_ROLE_NOT_GRANTED
SET DEFAULT ROLE `rrrrr` TO u1@localhost;
connection default;
--error ER_ROLE_NOT_GRANTED
SET DEFAULT ROLE `rrrrr` TO u1@localhost;
connection con1;
SET ROLE DEFAULT;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE `asdasd`;
connection default;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE `asdasd`;
connection con1;
SET ROLE DEFAULT;
SET ROLE ALL;
SET ROLE NONE;

connection default;
disconnect con1;
DROP DATABASE other;
DROP USER u1@localhost;
DROP USER r1;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
REVOKE r1 from u1@localhost;
DROP ROLE r1;
DROP USER u1@localhost;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE USER r1, r11;
GRANT r1 TO r11;
GRANT r11 TO u1@localhost;
connect(con1, localhost, u1, foo, test);
--error ER_ROLE_NOT_GRANTED
SET ROLE r1;
SET ROLE r11;
connection default;
disconnect con1;
DROP USER u1@localhost, r1, r11;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1@vilhelmina;
--error ER_UNKNOWN_AUTHID
GRANT R1@Vilhelmina TO u1@localhost;
GRANT r1@Vilhelmina TO u1@localhost;
connect(con1, localhost, u1, foo, test);
SET ROLE r1@Vilhelmina;
--error ER_ROLE_NOT_GRANTED
SET ROLE R1@vilhelmina;
--error ER_ROLE_NOT_GRANTED
SET ROLE R1@Vilhelmina;
connection default;
disconnect con1;
DROP USER u1@localhost, r1@vilhelmina;



CREATE ROLE `u1234567890123456789012345678901`;
CREATE USER 'u1'@'localhost';
GRANT u1234567890123456789012345678901 TO u1@localhost;
GRANT SELECT, UPDATE ON *.* TO u1234567890123456789012345678901;
SHOW GRANTS FOR u1@localhost USING u1234567890123456789012345678901;
REVOKE u1234567890123456789012345678901 FROM u1@localhost;
DROP ROLE u1234567890123456789012345678901;
DROP USER u1@localhost;
--error ER_WRONG_STRING_LENGTH
CREATE ROLE `u12345678901234567890123456789012`;
CREATE ROLE `PUBLIC`,`EVENT_SCHEDULER`,`127.0.0.1`,`a b`;
DROP ROLE `PUBLIC`,`EVENT_SCHEDULER`,`127.0.0.1`,`a b`;
CREATE ROLE PUBLIC;
DROP ROLE PUBLIC;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 TO u1@localhost;
CREATE ROLE r2;
connect(con1, localhost, u1, foo, test);
SHOW GRANTS;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE r2;
ALTER USER u1@localhost DEFAULT ROLE r1;
connection default;
disconnect con1;
DROP USER u1@localhost;
DROP ROLE r1,r2;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 TO u1@localhost;
CREATE ROLE r2;
GRANT r2 TO r1;
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.sys`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.session`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'count(//node)') as num_nodes;
SELECT ExtractValue(ROLES_GRAPHML(),'count(//edge)') as num_edges;
connect(con1, localhost, u1, foo, test);
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.sys`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.session`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'count(//node)') as num_nodes;
SELECT ExtractValue(ROLES_GRAPHML(),'count(//edge)') as num_edges;
connection default;
disconnect con1;
DROP USER u1@localhost;
DROP ROLE r1,r2;








CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1,r2;
GRANT r2 TO u1@localhost;
GRANT ALL ON test.* TO r2;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE r1,r2;
SELECT * FROM mysql.default_roles;
connect(con1, localhost, u1, foo, test);
SELECT current_role();
SET ROLE DEFAULT;
disconnect con1;
connection default;
DROP ROLE r1,r2;
DROP USER u1@localhost;



DROP TABLE IF EXISTS test.t5;
CREATE ROLE r1, r2;
GRANT CREATE ON test.* to r1 WITH GRANT OPTION;
GRANT r1 TO r2;
ALTER USER r2 DEFAULT ROLE r1;
ALTER USER r2 ACCOUNT UNLOCK;
--connect (con_r1, localhost, r2,,)
--error ER_MUST_CHANGE_PASSWORD
SELECT CURRENT_ROLE();
SET PASSWORD='test';
SELECT CURRENT_ROLE();
CREATE TABLE test.t5(a int);
GRANT CREATE ON test.* to r2;

connection default;
DROP ROLE r1, r2;
DROP TABLE test.t5;

--echo 
DROP USER IF EXISTS baseuser, admin1, admin2, r1, r2;
CREATE USER baseuser IDENTIFIED WITH caching_sha2_password,
            admin1 IDENTIFIED WITH caching_sha2_password,
            admin2 IDENTIFIED WITH caching_sha2_password;
GRANT PROXY ON baseuser TO admin1;
GRANT PROXY ON baseuser TO admin2;

CREATE ROLE r1, r2;
GRANT SELECT ON mysql.db to r1;
GRANT SELECT ON mysql.user to r2;
GRANT SELECT ON test.* to r2;
GRANT r1, r2 TO baseuser;
ALTER USER baseuser default role r2;

connect(con_base,localhost, baseuser,,);
SELECT USER(), CURRENT_USER(), CURRENT_ROLE();
SET ROLE ALL;
SELECT CURRENT_USER();
DISCONNECT con_base;

connect(con_admin1,localhost, admin1,,);
SELECT USER(), CURRENT_USER(), CURRENT_ROLE();
SET ROLE ALL;
SELECT CURRENT_USER();
DISCONNECT con_admin1;

connect(con_admin2, localhost, admin2,,);
SELECT USER(), CURRENT_USER(), CURRENT_ROLE();
SET ROLE ALL;
SELECT CURRENT_USER();
DISCONNECT con_admin2;

CONNECTION default;
DROP USER baseuser, admin1, admin2, r1, r2;

--echo 
--echo 
--echo 
CREATE ROLE a,a@localhost,`b`,`b`@local,`c c`,`aaa`, `a`@`a`;
CREATE USER u1 IDENTIFIED BY 'foo' DEFAULT ROLE a,a@localhost,`b`,`b`@local,`c c`,`aaa`, `a`@`a`;
--replace_regex /AS '(.*)'/AS '<hash>'/
SHOW CREATE USER u1;
--error ER_CANNOT_USER
CREATE USER u1;
--echo 
--replace_regex /AS '(.*)'/AS '<hash>'/
SHOW CREATE USER u1;
--echo 
CREATE ROLE r1;
CREATE USER u2 DEFAULT ROLE r1 REQUIRE SSL ACCOUNT LOCK;
SHOW CREATE USER u2;
SELECT user,host FROM mysql.user;
SELECT * FROM mysql.default_roles;
DROP USER u1,u2;
DROP ROLE a,a@localhost,`b`,`b`@local,`c c`,`aaa`, `a`@`a`;
CREATE USER u1;
--echo 
GRANT r1 TO u1;
ALTER USER u1 DEFAULT ROLE r1;
SHOW CREATE USER u1;
SELECT * FROM mysql.default_roles;
DROP USER u1;
DROP ROLE r1;
SELECT * FROM mysql.default_roles;

--echo 
--echo 
--echo 
CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
--error ER_ROLE_NOT_GRANTED
SET DEFAULT ROLE 'r1' TO u1@localhost;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE 'r1';
GRANT r1 TO u1@localhost;
SET DEFAULT ROLE 'r1' TO u1@localhost;
ALTER USER u1@localhost DEFAULT ROLE 'r1';
DROP USER u1@localhost;
CREATE ROLE r2;
--echo 
--error ER_USER_DOES_NOT_EXIST
CREATE USER u1@localhost IDENTIFIED BY 'foo' DEFAULT ROLE 'rr1';
--echo 
CREATE USER u1@localhost IDENTIFIED BY 'foo' DEFAULT ROLE 'r2';
GRANT r1 TO u1@localhost;
--echo 
SELECT * FROM mysql.role_edges;
SELECT * FROM mysql.default_roles;
DROP ROLE r1,r2;
DROP USER u1@localhost;
CREATE USER foo@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 to foo@localhost;
SET DEFAULT ROLE ALL TO foo@localhost;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
DROP ROLE r1;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
CREATE ROLE r1;
GRANT r1 TO foo@localhost;
SET DEFAULT ROLE ALL TO foo@localhost;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
DROP USER foo@localhost;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
CREATE USER foo@localhost IDENTIFIED BY 'foo' DEFAULT ROLE r1;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
REVOKE r1 FROM foo@localhost;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
GRANT CREATE USER ON *.* TO r1;
GRANT SELECT ON test.* TO r1;
GRANT r1 TO foo@localhost;
SET DEFAULT ROLE r1 TO foo@localhost;
connect(con_foo, localhost, foo, foo,test);
SELECT CURRENT_USER(),CURRENT_ROLE();
--echo 
CREATE USER 'ok' IDENTIFIED BY 'ok';
--echo 
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
CREATE USER 'fail' IDENTIFIED BY 'fail' DEFAULT ROLE 'r1';
connection default;
disconnect con_foo;
DROP USER foo@localhost,ok;
DROP ROLE r1;
CREATE USER foo@localhost;
CREATE ROLE r1;
GRANT r1 TO foo@localhost;
SET DEFAULT ROLE ALL TO foo@localhost;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
--echo 
SELECT * FROM mysql.role_edges;
DROP USER r1;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
--echo 
SELECT * FROM mysql.role_edges;
DROP USER foo@localhost;
--#
-- source: t/roles2.test:25
UPDATE db1.t1 SET c1=2;
--#
-- source: t/roles2.test:37
SHOW GRANTS FOR CURRENT_USER() USING r1;
--#
-- source: t/roles2.test:94
REVOKE SELECT ON db1.t1 FROM r1;
--#
-- source: t/roles2.test:104
GRANT SELECT(c1) ON db1.t1 TO r1;
--#
-- source: t/roles2.test:114
SELECT c1 FROM db1.t2;
--#
-- source: t/roles2.test:116
SELECT c2 FROM db1.t1;
--#
-- source: t/roles2.test:120
SELECT c1 FROM db1.t1;
--#
-- source: t/roles2.test:124
REVOKE SELECT(c1) ON db1.t1 FROM r1;
--#
-- source: t/roles2.test:153
CREATE TABLE db1.t3 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles2.test:159
GRANT SELECT ON *.* TO r2;
--#
-- source: t/roles2.test:160
GRANT SELECT ON db1.t2 TO r1 WITH GRANT OPTION;
--#
-- source: t/roles2.test:172
UPDATE db1.t2 SET c1=2;
--#
-- source: t/roles2.test:174
GRANT SELECT ON *.* TO u1@localhost;
--#
-- source: t/roles2.test:176
GRANT SELECT ON db1.* TO u1@localhost;
--#
-- source: t/roles2.test:178
GRANT SELECT ON db1.t1 TO u1@localhost;
--#
-- source: t/roles2.test:183
GRANT SELECT ON db1.t2 TO u1@localhost;
--#
-- source: t/roles2.test:184
REVOKE SELECT ON db1.t2 FROM u1@localhost;
--#
-- source: t/roles2.test:185
GRANT SELECT (c1) ON db1.t2 TO u1@localhost;
--#
-- source: t/roles2.test:186
REVOKE SELECT (c1) ON db1.t2 FROM u1@localhost;
--#
-- source: t/roles2.test:190
REVOKE SELECT ON *.* FROM r2;
--#
-- source: t/roles2.test:201
GRANT SELECT ON db1.* TO r2;
--#
-- source: t/roles2.test:223
REVOKE SELECT ON db1.* FROM r2;
--#
-- source: t/roles2.test:234
GRANT SELECT ON db1.t1 TO r2;
--#
-- source: t/roles2.test:244
SELECT * FROM db1.t3;
--#
-- source: t/roles2.test:253
REVOKE SELECT ON db1.t1 FROM r2;
--#
-- source: t/roles2.test:263
GRANT SELECT(c1) ON db1.t1 TO r2;
--#
-- source: t/roles2.test:273
SELECT c1 FROM db1.t3;
--#
-- source: t/roles2.test:283
REVOKE SELECT(c1) ON db1.t1 FROM r2;
--#
-- source: t/roles2.test:321
GRANT SELECT ON db1.t2 TO r1;
--#
-- source: t/roles2.test:324
SHOW GRANTS FOR u1@localhost USING r1,r2;
--#
-- source: t/roles2.test:327
SET ROLE r1,r2;
--#
-- source: t/roles2.test:455
CREATE ROLE r1, r2, r3, r4;
--#
-- source: t/roles2.test:462
CREATE DATABASE db1aaaa;
--#
-- source: t/roles2.test:463
CREATE DATABASE dddddb1;
--#
-- source: t/roles2.test:464
CREATE DATABASE secdb1;
--#
-- source: t/roles2.test:465
CREATE DATABASE secdb2;
--#
-- source: t/roles2.test:468
CREATE TABLE db2.t1 (c2 INT);
--#
-- source: t/roles2.test:469
CREATE TABLE dddddb1.t1 (c2 INT);
--#
-- source: t/roles2.test:470
CREATE TABLE db1aaaa.t1 (c2 INT);
--#
-- source: t/roles2.test:471
CREATE TABLE secdb1.t1 (c1 INT);
--#
-- source: t/roles2.test:472
CREATE TABLE secdb2.t1 (c2 INT);
--#
-- source: t/roles2.test:474
INSERT INTO db1.t1 VALUES (1),(2),(3);
--#
-- source: t/roles2.test:476
INSERT INTO dddddb1.t1 VALUES (1),(2),(3);
--#
-- source: t/roles2.test:477
INSERT INTO db1aaaa.t1 VALUES (1),(2),(3);
--#
-- source: t/roles2.test:479
GRANT SELECT ON `db_`.* TO r1;
--#
-- source: t/roles2.test:480
GRANT SELECT ON `db%`.* TO r2;
--#
-- source: t/roles2.test:481
GRANT SELECT ON `db%`.* TO r3 WITH GRANT OPTION;
--#
-- source: t/roles2.test:482
GRANT SELECT ON `secdb1`.* TO r4 WITH GRANT OPTION;
--#
-- source: t/roles2.test:484
GRANT r1,r2,r3,r4 TO u1@localhost;
--#
-- source: t/roles2.test:496
SELECT * FROM db1aaaa.t1;
--#
-- source: t/roles2.test:498
SELECT * FROM dddddb1.t1;
--#
-- source: t/roles2.test:500
SET ROLE r2;
--#
-- source: t/roles2.test:519
GRANT SELECT ON db_.* TO u2@localhost;
--#
-- source: t/roles2.test:523
GRANT SELECT ON `%db1`.* TO u2@localhost;
--#
-- source: t/roles2.test:525
SET ROLE r4;
--#
-- source: t/roles2.test:527
GRANT SELECT ON `secdb1`.* TO u2@localhost;
--#
-- source: t/roles2.test:528
GRANT SELECT ON `secdb1`.`t1` TO u2@localhost;
--#
-- source: t/roles2.test:532
GRANT SELECT ON `secdb%`.* TO u2@localhost;
--#
-- source: t/roles2.test:534
GRANT SELECT ON `secdb_`.* TO u2@localhost;
--#
-- source: t/roles2.test:536
GRANT SELECT ON `secdb_`.`t1` TO u2@localhost;
--#
-- source: t/roles2.test:540
GRANT INSERT ON `%db1`.* TO r1;
--#
-- source: t/roles2.test:546
INSERT INTO dddddb1.t1 VALUES (1);
--#
-- source: t/roles2.test:550
INSERT INTO db2.t1 VALUES (1);
--#
-- source: t/roles2.test:554
DROP ROLE r1,r2,r3,r4;
--#
-- source: t/roles2.test:558
DROP DATABASE db1aaaa;
--#
-- source: t/roles2.test:559
DROP DATABASE dddddb1;
--#
-- source: t/roles2.test:560
DROP DATABASE secdb1;
--#
-- source: t/roles2.test:561
DROP DATABASE secdb2;
--#
-- source: t/roles2.test:571
CREATE USER 'u1'@'' IDENTIFIED BY '123';
--#
-- source: t/roles2.test:572
GRANT SELECT ON *.* TO 'u1'@'';
--#
-- source: t/roles2.test:573
CREATE USER 'r1'@'' IDENTIFIED BY '123';
--#
-- source: t/roles2.test:574
CREATE USER 'r2'@'' IDENTIFIED BY '123';
--#
-- source: t/roles2.test:575
GRANT ROLE_ADMIN ON *.* TO current_user();
--#
-- source: t/roles2.test:576
GRANT 'r1'@'' TO 'u1'@'';
--#
-- source: t/roles2.test:577
GRANT 'r2'@'' TO 'u1'@'';
--#
-- source: t/roles2.test:578
SET DEFAULT ROLE 'r1'@'', 'r2'@'' TO 'u1'@'';
--#
-- source: t/roles2.test:579
REVOKE 'r1'@'' FROM 'u1'@'';
--#
-- source: t/roles2.test:580
REVOKE 'r2'@'' FROM 'u1'@'';
--#
-- source: t/roles2.test:581
DROP USER 'u1'@'','r1'@'','r2'@'';
--#
-- source: t/roles_bugs.test:9
SELECT CHARSET(CURRENT_ROLE()) = @@character_set_system;
--#
-- source: t/roles_bugs.test:10
SELECT CHARSET(ROLES_GRAPHML()) = @@character_set_system;
--#
-- source: t/roles_bugs.test:13
CREATE TABLE t1 AS
  SELECT CURRENT_ROLE() AS CURRENT_ROLE, ROLES_GRAPHML() AS ROLES_GRAPHML;
--#
-- source: t/roles_bugs.test:20
GRANT r1 TO root@localhost;
--#
-- source: t/roles_bugs.test:29
REVOKE r1 FROM root@localhost;
--#
-- source: t/roles_bugs.test:37
CREATE USER uu@localhost, u1@localhost;
--#
-- source: t/roles_bugs.test:39
GRANT CREATE ROLE, DROP ROLE ON *.* TO uu@localhost;
--#
-- source: t/roles_bugs.test:48
DROP ROLE u1@localhost;
--#
-- source: t/roles_bugs.test:53
DROP USER uu@localhost, u1@localhost;
--#
-- source: t/roles_bugs.test:62
CREATE table my_db.t1 (id int primary key);
--#
-- source: t/roles_bugs.test:63
CREATE ROLE my_role;
--#
-- source: t/roles_bugs.test:64
CREATE USER my_user, foo@localhost, baz@localhost;
--#
-- source: t/roles_bugs.test:66
GRANT ALL ON *.* to my_role, foo@localhost;
--#
-- source: t/roles_bugs.test:67
GRANT EXECUTE ON *.* TO my_user, baz@localhost;
--#
-- source: t/roles_bugs.test:68
GRANT my_role TO my_user, baz@localhost;
--#
-- source: t/roles_bugs.test:69
SET DEFAULT ROLE my_role TO my_user;
--#
-- source: t/roles_bugs.test:74
CREATE DEFINER=foo@localhost PROCEDURE my_db.foo_proc()
BEGIN
INSERT into my_db.t1 values(2) on duplicate key UPDATE id = values(id) + 200;
END $$
DELIMITER ;$$



DELIMITER;
--#
-- source: t/roles_bugs.test:83
CREATE DEFINER=baz@localhost PROCEDURE my_db.baz_proc()
BEGIN
set ROLE all;
INSERT into my_db.t1 values(4) on duplicate key UPDATE id = values(id) + 400;
END $$
DELIMITER ;$$

--connect(my_user_con, localhost, my_user,,,)
INSERT into my_db.t1 values(5);
--echo 
INSERT into my_db.t1 values(8) on duplicate key UPDATE id = values(id) + 800;
CALL my_db.foo_proc();
CALL my_db.baz_proc();

connection default;
--echo 
REVOKE ALL ON *.* FROM my_role;
REVOKE ALL ON *.* FROM foo@localhost;
GRANT EXECUTE ON *.* TO foo@localhost;

--echo 
connection my_user_con;
--error ER_TABLEACCESS_DENIED_ERROR
INSERT into my_db.t1 values(10);
--error ER_TABLEACCESS_DENIED_ERROR
CALL my_db.baz_proc();
--error ER_TABLEACCESS_DENIED_ERROR
CALL my_db.foo_proc();
--echo 
connection default;
disconnect my_user_con;
DROP DATABASE my_db;
DROP USER my_user;
DROP USER foo@localhost, baz@localhost;
DROP ROLE my_role;

--echo 
--echo 
--echo 
CREATE USER u1, u2;
CREATE ROLE r1, r2;
GRANT r2 TO r1 WITH ADMIN OPTION;
GRANT r1 TO u1 WITH ADMIN OPTION;
connect(conn_u1,localhost, u1,,,,);
GRANT r1 TO u2;
REVOKE r1 FROM u2;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
GRANT r2 TO u2;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
REVOKE r2 FROM u2;
SET ROLE r1;
GRANT r1 TO u2;
REVOKE r1 FROM u2;
GRANT r2 TO u2;
REVOKE r2 FROM u2;
connection default;
disconnect conn_u1;
DROP ROLE r1, r2;
DROP USER u1, u2;

CREATE USER u1;
CREATE ROLE r1, r2;
GRANT CREATE USER ON *.* TO u1;
GRANT r1 TO u1 WITH ADMIN OPTION;
connect(conn_u1, localhost, u1,,,,);
CREATE USER u2 DEFAULT ROLE r1;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
CREATE USER u3 DEFAULT ROLE r2;
connection default;
disconnect conn_u1;
DROP ROLE r1, r2;
DROP USER u1, u2;

--echo 
--echo 
--echo 
--echo 

--echo 
CREATE DATABASE bug_test;
CREATE TABLE bug_test.test_table (test_id int, test_data varchar(50),
row_is_verified bool);
INSERT INTO bug_test.test_table VALUES(1, 'valueA', FALSE);

--echo 
CREATE ROLE `r_verifier`@`localhost`;
CREATE USER `TestUserFails`@`localhost` IDENTIFIED BY 'test';
CREATE USER `TestUserWorks`@`localhost` IDENTIFIED BY 'test';

--echo 
GRANT SELECT ON bug_test.* TO `r_verifier`@`localhost`;
GRANT UPDATE (row_is_verified) ON bug_test.test_table TO `r_verifier`@`localhost`;

--echo 
GRANT SELECT ON bug_test.* TO `TestUserWorks`@`localhost`;
GRANT UPDATE (row_is_verified) ON bug_test.test_table TO `TestUserWorks`@`localhost`;

--echo 
GRANT `r_verifier`@`localhost` TO `TestUserFails`@`localhost`;
SET DEFAULT ROLE `r_verifier`@`localhost` TO `TestUserFails`@`localhost`;

SHOW GRANTS FOR `r_verifier`@`localhost`;
SHOW GRANTS FOR `TestUserFails`@`localhost`;

connect(con1, localhost, TestUserWorks, test, bug_test);
SELECT CURRENT_USER(), CURRENT_ROLE();
SELECT test_id, test_data, row_is_verified FROM bug_test.test_table;
UPDATE bug_test.test_table SET row_is_verified = TRUE WHERE test_id=1;
SELECT test_id, test_data, row_is_verified FROM bug_test.test_table;

--echo 
connect(con2, localhost, TestUserFails, test, bug_test);
SELECT CURRENT_USER(), CURRENT_ROLE();
SELECT test_id, test_data, row_is_verified FROM bug_test.test_table;
UPDATE bug_test.test_table SET row_is_verified = TRUE WHERE test_id=1;

--echo 
connection default;
disconnect con1;
disconnect con2;

DROP USER `TestUserFails`@`localhost`, `TestUserWorks`@`localhost`;
DROP ROLE `r_verifier`@`localhost`;
DROP DATABASE bug_test;


--echo 
--echo 
--echo 
CREATE ROLE r1,r2,r3,r4;
GRANT r1 TO r2;
GRANT r2 TO r3;
GRANT r4 TO r3;

--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r1 TO r1;
--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r2 TO r1;
--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r3 TO r1;

SET @save_mandatory_roles = @@global.mandatory_roles;
SET GLOBAL mandatory_roles = 'r4';
--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r3 TO r4;

SET GLOBAL mandatory_roles = @save_mandatory_roles;
DROP ROLE r1,r2,r3,r4;


--echo 
--echo 
--echo 
--echo 
CREATE ROLE test_role;
GRANT SELECT ON *.* TO test_role;
CREATE USER test_user DEFAULT ROLE test_role;

--echo 
connect(con1,localhost,test_user,,);
SELECT current_role(), current_user();
SHOW GRANTS FOR test_role;
SHOW GRANTS FOR test_user;
SHOW CREATE DATABASE mysql;
--echo 
connection default;
DROP ROLE test_role;
DROP USER test_user;
disconnect con1;


--echo 
--echo 
--echo 

CREATE DATABASE testdb1;
CREATE TABLE testdb1.t1(c1 int);
CREATE USER testuser;
GRANT ALL PRIVILEGES ON testdb1.* TO testuser;

--echo 
connect(con1,localhost,testuser,,);
SELECT CURRENT_USER();

--echo 
USE testdb1;
SHOW TABLES;
SET ROLE DEFAULT;
SHOW TABLES;
SET ROLE ALL;
SHOW TABLES;
SET ROLE NONE;
SHOW TABLES;

--echo 
connection default;
SELECT CURRENT_USER();

CREATE DATABASE testdb2;
CREATE TABLE testdb2.t2(c2 int);
CREATE ROLE testrole;
GRANT ALL PRIVILEGES ON testdb2.* TO testrole;
GRANT testrole TO testuser;

--echo 
connection con1;
SELECT CURRENT_USER();

--echo 
SET ROLE testrole;
USE testdb2;
SHOW TABLES;
SET ROLE DEFAULT;
--error 1044
SHOW TABLES;
SET ROLE testrole;
USE testdb2;
SHOW TABLES;
SET ROLE ALL EXCEPT testrole;
--error 1044
SHOW TABLES;

--echo 
connection default;
DROP DATABASE testdb1;
DROP DATABASE testdb2;
DROP ROLE testrole;
DROP USER testuser;
disconnect con1;

--echo
--echo 
--echo


--source include/wait_until_count_sessions.inc
--#
-- source: t/roles_bugs_debug.test:19
CREATE ROLE foo_role;
--#
-- source: t/roles_bugs_debug.test:20
CREATE USER foo, bar;
--#
-- source: t/roles_bugs_debug.test:22
GRANT INSERT(id), UPDATE(id), SELECT(id) ON my_db.t1 to foo_role, bar;
--#
-- source: t/roles_bugs_debug.test:23
GRANT EXECUTE, SYSTEM_VARIABLES_ADMIN ON *.* TO foo, bar;
--#
-- source: t/roles_bugs_debug.test:24
GRANT foo_role TO foo;
--#
-- source: t/roles_bugs_debug.test:25
SET DEFAULT ROLE foo_role TO foo;
--#
-- source: t/roles_bugs_debug.test:28
SET DEBUG_SYNC='in_check_grant_all_columns SIGNAL s1 WAIT_FOR s2';
--#
-- source: t/roles_bugs_debug.test:34
SET DEBUG_SYNC='now WAIT_FOR s1';
--#
-- source: t/roles_bugs_debug.test:35
SET DEBUG_SYNC='after_table_grant_revoke SIGNAL s2';
--#
-- source: t/roles_bugs_debug.test:36
REVOKE ALL ON my_db.t1 FROM foo_role;
--#
-- source: t/roles_bugs_debug.test:43
INSERT into my_db.t1 values(9) on duplicate key UPDATE id = values(id) + 90;
--#
-- source: t/roles_bugs_debug.test:54
REVOKE ALL ON my_db.t1 FROM bar;
--#
-- source: t/roles_bugs_debug.test:69
DROP USER foo, bar;
--#
-- source: t/roles_bugs_debug.test:70
DROP ROLE foo_role;
--#
-- source: t/roles_bugs_debug.test:77
CREATE USER b35471453@localhost;
--#
-- source: t/roles_bugs_debug.test:78
GRANT CREATE ROLE, DROP ROLE ON *.* TO b35471453@localhost;
--#
-- source: t/roles_bugs_debug.test:80
CREATE TABLE t35471453(c1 INT);
--#
-- source: t/roles_bugs_debug.test:87
GRANT SET_ANY_DEFINER, ALLOW_NONEXISTENT_DEFINER ON *.* TO b35471453@localhost;
--#
-- source: t/roles_bugs_debug.test:94
REVOKE SET_ANY_DEFINER, ALLOW_NONEXISTENT_DEFINER ON *.* FROM b35471453@localhost;
--#
-- source: t/roles_bugs_debug.test:99
DROP ROLE IF EXISTS role_35471453;
--#
-- source: t/roles_bugs_debug.test:107
DROP VIEW v35471453;
--#
-- source: t/roles_bugs_debug.test:108
DROP TABLE t35471453;
--#
-- source: t/roles_bugs_debug.test:112
REVOKE CREATE ROLE, DROP ROLE, SET_ANY_DEFINER, ALLOW_NONEXISTENT_DEFINER ON *.* FROM b35471453@localhost;
--#
-- source: t/roles_bugs_debug.test:113
DROP USER b35471453@localhost;
--#
-- source: t/roles_bugs_wildcard.test:12
GRANT CREATE, DROP ON db_name.* TO r1;
--#
-- source: t/roles_bugs_wildcard.test:23
CREATE DATABASE db_name;
--#
-- source: t/roles_bugs_wildcard.test:24
DROP DATABASE db_name;
--#
-- source: t/roles_bugs_wildcard.test:26
CREATE DATABASE db1name;
--#
-- source: t/roles_bugs_wildcard.test:27
DROP DATABASE db1name;
--#
-- source: t/roles_bugs_wildcard.test:40
CREATE USER testuser;
--#
-- source: t/roles_bugs_wildcard.test:41
CREATE ROLE abc_all_ro_role;
--#
-- source: t/roles_bugs_wildcard.test:43
GRANT ALL ON test.* to testuser;
--#
-- source: t/roles_bugs_wildcard.test:44
GRANT SELECT ON `db\_name`.* to abc_all_ro_role;
--#
-- source: t/roles_bugs_wildcard.test:45
GRANT abc_all_ro_role TO testuser;
--#
-- source: t/roles_bugs_wildcard.test:46
SET DEFAULT ROLE ALL TO testuser;
--#
-- source: t/roles_bugs_wildcard.test:51
USE db_name;
--#
-- source: t/roles_bugs_wildcard.test:56
DROP ROLE abc_all_ro_role;
--#
-- source: t/roles_bugs_wildcard.test:57
DROP USER testuser;
--#
-- source: t/rollback.test:7
CREATE TABLE t0 (j INT);
--#
-- source: t/rollback.test:9
CREATE TEMPORARY TABLE tt AS SELECT * FROM t1;
--#
-- source: t/rollback.test:10
INSERT INTO tt VALUES (1), (2), (3);
--#
-- source: t/rollback.test:20
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DROP TABLES t0, t1";
--#
-- source: t/rollback_myisam.test:15
create table t1 (n int not null primary key) engine=myisam;
--#
-- source: t/rollback_myisam.test:21
show errors;
--#
-- source: t/rollback_myisam.test:22
select @@warning_count,@@error_count;
--#
-- source: t/round.test:7
CREATE TABLE t1 (sint8 tinyint not null);
--#
-- source: t/round.test:8
INSERT INTO t1 VALUES ('0.1');
--#
-- source: t/round.test:9
INSERT INTO t1 VALUES ('0.5');
--#
-- source: t/round.test:10
INSERT INTO t1 VALUES ('127.4');
--#
-- source: t/round.test:11
INSERT INTO t1 VALUES ('127.5');
--#
-- source: t/round.test:12
INSERT INTO t1 VALUES ('-0.1');
--#
-- source: t/round.test:13
INSERT INTO t1 VALUES ('-0.5');
--#
-- source: t/round.test:14
INSERT INTO t1 VALUES ('-127.4');
--#
-- source: t/round.test:15
INSERT INTO t1 VALUES ('-127.5');
--#
-- source: t/round.test:16
INSERT INTO t1 VALUES ('-128.4');
--#
-- source: t/round.test:17
INSERT INTO t1 VALUES ('-128.5');
--#
-- source: t/round.test:21
CREATE TABLE t1 (uint8 tinyint unsigned not null);
--#
-- source: t/round.test:28
INSERT INTO t1 VALUES ('255.4');
--#
-- source: t/round.test:29
INSERT INTO t1 VALUES ('255.5');
--#
-- source: t/round.test:34
CREATE TABLE t1 (sint16 smallint not null);
--#
-- source: t/round.test:37
INSERT INTO t1 VALUES ('32767.4');
--#
-- source: t/round.test:38
INSERT INTO t1 VALUES ('32767.5');
--#
-- source: t/round.test:41
INSERT INTO t1 VALUES ('-32767.4');
--#
-- source: t/round.test:42
INSERT INTO t1 VALUES ('-32767.5');
--#
-- source: t/round.test:43
INSERT INTO t1 VALUES ('-32768.4');
--#
-- source: t/round.test:44
INSERT INTO t1 VALUES ('-32768.5');
--#
-- source: t/round.test:49
CREATE TABLE t1 (uint16 smallint unsigned not null);
--#
-- source: t/round.test:56
INSERT INTO t1 VALUES ('65535.4');
--#
-- source: t/round.test:57
INSERT INTO t1 VALUES ('65535.5');
--#
-- source: t/round.test:61
CREATE TABLE t1 (sint24 mediumint not null);
--#
-- source: t/round.test:64
INSERT INTO t1 VALUES ('8388607.4');
--#
-- source: t/round.test:65
INSERT INTO t1 VALUES ('8388607.5');
--#
-- source: t/round.test:68
INSERT INTO t1 VALUES ('-8388607.4');
--#
-- source: t/round.test:69
INSERT INTO t1 VALUES ('-8388607.5');
--#
-- source: t/round.test:70
INSERT INTO t1 VALUES ('-8388608.4');
--#
-- source: t/round.test:71
INSERT INTO t1 VALUES ('-8388608.5');
--#
-- source: t/round.test:75
CREATE TABLE t1 (uint24 mediumint unsigned not null);
--#
-- source: t/round.test:82
INSERT INTO t1 VALUES ('16777215.4');
--#
-- source: t/round.test:83
INSERT INTO t1 VALUES ('16777215.5');
--#
-- source: t/round.test:87
CREATE TABLE t1 (sint64 bigint not null);
--#
-- source: t/round.test:90
INSERT INTO t1 VALUES ('9223372036854775807.4');
--#
-- source: t/round.test:91
INSERT INTO t1 VALUES ('9223372036854775807.5');
--#
-- source: t/round.test:94
INSERT INTO t1 VALUES ('-9223372036854775807.4');
--#
-- source: t/round.test:95
INSERT INTO t1 VALUES ('-9223372036854775807.5');
--#
-- source: t/round.test:96
INSERT INTO t1 VALUES ('-9223372036854775808.4');
--#
-- source: t/round.test:97
INSERT INTO t1 VALUES ('-9223372036854775808.5');
--#
-- source: t/round.test:101
CREATE TABLE t1 (uint64 bigint unsigned not null);
--#
-- source: t/round.test:108
INSERT INTO t1 VALUES ('18446744073709551615.4');
--#
-- source: t/round.test:109
INSERT INTO t1 VALUES ('18446744073709551615.5');
--#
-- source: t/round.test:110
INSERT INTO t1 VALUES ('1844674407370955161.0');
--#
-- source: t/round.test:111
INSERT INTO t1 VALUES ('1844674407370955161.1');
--#
-- source: t/round.test:112
INSERT INTO t1 VALUES ('1844674407370955161.2');
--#
-- source: t/round.test:113
INSERT INTO t1 VALUES ('1844674407370955161.3');
--#
-- source: t/round.test:114
INSERT INTO t1 VALUES ('1844674407370955161.4');
--#
-- source: t/round.test:115
INSERT INTO t1 VALUES ('1844674407370955161.5');
--#
-- source: t/round.test:116
INSERT INTO t1 VALUES ('1844674407370955161.0e1');
--#
-- source: t/round.test:117
INSERT INTO t1 VALUES ('1844674407370955161.1e1');
--#
-- source: t/round.test:118
INSERT INTO t1 VALUES ('1844674407370955161.2e1');
--#
-- source: t/round.test:119
INSERT INTO t1 VALUES ('1844674407370955161.3e1');
--#
-- source: t/round.test:120
INSERT INTO t1 VALUES ('1844674407370955161.4e1');
--#
-- source: t/round.test:121
INSERT INTO t1 VALUES ('1844674407370955161.5e1');
--#
-- source: t/round.test:122
INSERT INTO t1 VALUES ('18446744073709551610e-1');
--#
-- source: t/round.test:123
INSERT INTO t1 VALUES ('18446744073709551611e-1');
--#
-- source: t/round.test:124
INSERT INTO t1 VALUES ('18446744073709551612e-1');
--#
-- source: t/round.test:125
INSERT INTO t1 VALUES ('18446744073709551613e-1');
--#
-- source: t/round.test:126
INSERT INTO t1 VALUES ('18446744073709551614e-1');
--#
-- source: t/round.test:127
INSERT INTO t1 VALUES ('18446744073709551615e-1');
--#
-- source: t/round.test:131
CREATE TABLE t1 (str varchar(128), sint64 bigint not null default 0);
--#
-- source: t/round.test:132
INSERT INTO t1 (str) VALUES ('1.5');
--#
-- source: t/round.test:133
INSERT INTO t1 (str) VALUES ('1.00005e4');
--#
-- source: t/round.test:134
INSERT INTO t1 (str) VALUES ('1.0005e3');
--#
-- source: t/round.test:135
INSERT INTO t1 (str) VALUES ('1.005e2');
--#
-- source: t/round.test:136
INSERT INTO t1 (str) VALUES ('1.05e1');
--#
-- source: t/round.test:137
INSERT INTO t1 (str) VALUES ('1.5e0');
--#
-- source: t/round.test:138
INSERT INTO t1 (str) VALUES ('100005e-1');
--#
-- source: t/round.test:139
INSERT INTO t1 (str) VALUES ('100050e-2');
--#
-- source: t/round.test:140
INSERT INTO t1 (str) VALUES ('100500e-3');
--#
-- source: t/round.test:141
INSERT INTO t1 (str) VALUES ('105000e-4');
--#
-- source: t/round.test:142
INSERT INTO t1 (str) VALUES ('150000e-5');
--#
-- source: t/round.test:143
UPDATE t1 SET sint64=str;
--#
-- source: t/round.test:150
SELECT ROUND(4054410556, -90121447944986105767675502273012972);
--#
-- source: t/row.test:6
select (1,2,3) IN ((3,2,3), (1,2,3), (1,3,3));
--#
-- source: t/row.test:7
select row(10,2,3) IN (row(3,2,3), row(1,2,3), row(1,3,3));
--#
-- source: t/row.test:8
select row(1,2,3) IN (row(3,NULL,3), row(1,2,3), row(1,3,3));
--#
-- source: t/row.test:9
select row(10,2,3) IN (row(3,NULL,3), row(1,2,3), row(1,3,3));
--#
-- source: t/row.test:10
select row('a',1.5,3) IN (row(1,2,3), row('a',1.5,3), row('a','a','a'));
--#
-- source: t/row.test:11
select row('a',0,3) IN (row(3,2,3), row('a','a','3'), row(1,3,3));
--#
-- source: t/row.test:12
select row('a',0,3) IN (row(3,2,3), row('a','0','3'), row(1,3,3));
--#
-- source: t/row.test:13
select row('a',1.5,3) IN (row(3,NULL,3), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:14
select row('b',1.5,3) IN (row(3,NULL,3), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:15
select row('b',1.5,3) IN (row('b',NULL,3), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:16
select row('b',1.5,3) IN (row('b',NULL,4), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:17
select (1,2,(3,4)) IN ((3,2,(3,4)), (1,2,(3,4)));
--#
-- source: t/row.test:19
select row(1,2,row(3,4)) IN (row(3,2,row(3,4)), row(1,2,4));
--#
-- source: t/row.test:20
select row(1,2,row(3,4)) IN (row(3,2,row(3,4)), row(1,2,row(3,NULL)));
--#
-- source: t/row.test:21
explain select row(1,2,row(3,4)) IN (row(3,2,row(3,4)), row(1,2,row(3,NULL)));
--#
-- source: t/row.test:22
select row(1,2,row(3,null)) IN (row(3,2,row(3,4)), row(1,2,row(4,5)));
--#
-- source: t/row.test:23
select row(1,2,row(3,null)) IN (row(3,2,row(3,4)), row(1,2,row(3,5)));
--#
-- source: t/row.test:25
SELECT (1,2,3)=(0,NULL,3);
--#
-- source: t/row.test:26
SELECT (1,2,3)=(1,NULL,3);
--#
-- source: t/row.test:27
SELECT (1,2,3)=(1,NULL,0);
--#
-- source: t/row.test:29
SELECT ROW(1,2,3)=ROW(1,2,3);
--#
-- source: t/row.test:30
SELECT ROW(2,2,3)=ROW(1+1,2,3);
--#
-- source: t/row.test:31
SELECT ROW(1,2,3)=ROW(1+1,2,3);
--#
-- source: t/row.test:32
SELECT ROW(1,2,3)<ROW(1+1,2,3);
--#
-- source: t/row.test:33
SELECT ROW(1,2,3)>ROW(1+1,2,3);
--#
-- source: t/row.test:34
SELECT ROW(1,2,3)<=ROW(1+1,2,3);
--#
-- source: t/row.test:35
SELECT ROW(1,2,3)>=ROW(1+1,2,3);
--#
-- source: t/row.test:36
SELECT ROW(1,2,3)<>ROW(1+1,2,3);
--#
-- source: t/row.test:37
SELECT ROW(NULL,2,3)=ROW(NULL,2,3);
--#
-- source: t/row.test:38
SELECT ROW(NULL,2,3)<=>ROW(NULL,2,3);
--#
-- source: t/row.test:39
SELECT ROW(1,2,ROW(3,4,5))=ROW(1,2,ROW(3,4,5));
--#
-- source: t/row.test:40
SELECT ROW('test',2,3.33)=ROW('test',2,3.33);
--#
-- source: t/row.test:42
SELECT ROW('test',2,3.33)=ROW('test',2,3.33,4);
--#
-- source: t/row.test:43
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,ROW(3,33));
--#
-- source: t/row.test:44
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,ROW(3,3));
--#
-- source: t/row.test:45
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,ROW(3,NULL));
--#
-- source: t/row.test:47
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,4);
--#
-- source: t/row.test:49
create table t1 ( a int, b int, c int);
--#
-- source: t/row.test:50
insert into t1 values (1,2,3), (2,3,1), (3,2,1), (1,2,NULL);
--#
-- source: t/row.test:51
select * from t1 where ROW(1,2,3)=ROW(a,b,c);
--#
-- source: t/row.test:52
select * from t1 where ROW(0,2,3)=ROW(a,b,c);
--#
-- source: t/row.test:53
select * from t1 where ROW(1,2,3)<ROW(a,b,c);
--#
-- source: t/row.test:54
select ROW(a,2,3) IN(row(1,b,c), row(2,3,1)) from t1;
--#
-- source: t/row.test:55
select ROW(c,2,3) IN(row(1,b,a), row(2,3,1)) from t1;
--#
-- source: t/row.test:56
select ROW(a,b,c) IN(row(1,2,3), row(3,2,1)) from t1;
--#
-- source: t/row.test:57
select ROW(1,2,3) IN(row(a,b,c), row(1,2,3)) from t1;
--#
-- source: t/row.test:61
select ROW(1,1);
--#
-- source: t/row.test:65
select 1 from t1 where ROW(1,1);
--#
-- source: t/row.test:67
select count(*) from t1 order by ROW(1,1);
--#
-- source: t/row.test:69
select count(*) from t1 having (1,1) order by i;
--#
-- source: t/row.test:73
insert into t1 values (1, 4);
--#
-- source: t/row.test:74
insert into t1 values (10, 40);
--#
-- source: t/row.test:76
insert into t1 values (10, 43);
--#
-- source: t/row.test:78
insert into t1 values (10, 41);
--#
-- source: t/row.test:82
select a, MAX(b), (1, MAX(b)) = (1, 4) from t1 group by a;
--#
-- source: t/row.test:84
SELECT ROW(2,10) <=> ROW(3,4);
--#
-- source: t/row.test:85
SELECT ROW(NULL,10) <=> ROW(3,NULL);
--#
-- source: t/row.test:92
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),ROW(1,1));
--#
-- source: t/row.test:94
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),ROW(1,1),ROW(1,ROW(2,3)));
--#
-- source: t/row.test:96
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),ROW(1,ROW(2,2,2)));
--#
-- source: t/row.test:98
SELECT ROW(1,ROW(2,3,4)) IN (ROW(1,ROW(2,3,4)),ROW(1,ROW(2,2)));
--#
-- source: t/row.test:101
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),(SELECT 1,1));
--#
-- source: t/row.test:103
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),(SELECT 1,1),ROW(1,ROW(2,4)));
--#
-- source: t/row.test:105
SELECT ROW(1,ROW(2,3)) IN ((SELECT 1,1),ROW(1,ROW(2,3)));
--#
-- source: t/row.test:108
SELECT ROW(2,1) IN (ROW(21,2),ROW(ROW(1,1,3),0));
--#
-- source: t/row.test:110
SELECT ROW(2,1) IN (ROW(ROW(1,1,3),0),ROW(21,2));
--#
-- source: t/row.test:115
CREATE TABLE t1(a int, b int, c int);
--#
-- source: t/row.test:116
INSERT INTO t1 VALUES (1, 2, 3),
  (NULL, 2, 3  ), (1, NULL, 3  ), (1, 2,   NULL),
  (NULL, 2, 3+1), (1, NULL, 3+1), (1, 2+1, NULL),
  (NULL, 2, 3-1), (1, NULL, 3-1), (1, 2-1, NULL);
--#
-- source: t/row.test:121
SELECT (1,2,3) = (1,   NULL, 3);
--#
-- source: t/row.test:122
SELECT (1,2,3) = (1+1, NULL, 3);
--#
-- source: t/row.test:123
SELECT (1,2,3) = (1,   NULL, 3+1);
--#
-- source: t/row.test:124
SELECT * FROM t1 WHERE (a,b,c) = (1,2,3);
--#
-- source: t/row.test:126
SELECT (1,2,3) <> (1,   NULL, 3);
--#
-- source: t/row.test:127
SELECT (1,2,3) <> (1+1, NULL, 3);
--#
-- source: t/row.test:128
SELECT (1,2,3) <> (1,   NULL, 3+1);
--#
-- source: t/row.test:129
SELECT * FROM t1 WHERE (a,b,c) <> (1,2,3);
--#
-- source: t/row.test:131
SELECT (1,2,3) < (NULL, 2,    3);
--#
-- source: t/row.test:132
SELECT (1,2,3) < (1,    NULL, 3);
--#
-- source: t/row.test:133
SELECT (1,2,3) < (1-1,  NULL, 3);
--#
-- source: t/row.test:134
SELECT (1,2,3) < (1+1,  NULL, 3);
--#
-- source: t/row.test:135
SELECT * FROM t1 WHERE (a,b,c) < (1,2,3);
--#
-- source: t/row.test:137
SELECT (1,2,3) <= (NULL, 2,    3);
--#
-- source: t/row.test:138
SELECT (1,2,3) <= (1,    NULL, 3);
--#
-- source: t/row.test:139
SELECT (1,2,3) <= (1-1,  NULL, 3);
--#
-- source: t/row.test:140
SELECT (1,2,3) <= (1+1,  NULL, 3);
--#
-- source: t/row.test:141
SELECT * FROM t1 WHERE (a,b,c) <= (1,2,3);
--#
-- source: t/row.test:143
SELECT (1,2,3) > (NULL, 2,    3);
--#
-- source: t/row.test:144
SELECT (1,2,3) > (1,    NULL, 3);
--#
-- source: t/row.test:145
SELECT (1,2,3) > (1-1,  NULL, 3);
--#
-- source: t/row.test:146
SELECT (1,2,3) > (1+1,  NULL, 3);
--#
-- source: t/row.test:147
SELECT * FROM t1 WHERE (a,b,c) > (1,2,3);
--#
-- source: t/row.test:149
SELECT (1,2,3) >= (NULL, 2,    3);
--#
-- source: t/row.test:150
SELECT (1,2,3) >= (1,    NULL, 3);
--#
-- source: t/row.test:151
SELECT (1,2,3) >= (1-1,  NULL, 3);
--#
-- source: t/row.test:152
SELECT (1,2,3) >= (1+1,  NULL, 3);
--#
-- source: t/row.test:153
SELECT * FROM t1 WHERE (a,b,c) >= (1,2,3);
--#
-- source: t/row.test:162
SELECT ROW(1,1,1) = ROW(1,1,1) as `1`, ROW(1,1,1) = ROW(1,2,1) as `0`, ROW(1,NULL,1) = ROW(2,2,1) as `0`, ROW(1,NULL,1) = ROW(1,2,2) as `0`, ROW(1,NULL,1) = ROW(1,2,1) as `null` ;
--#
-- source: t/row.test:163
select row(NULL,1)=(2,0);
--#
-- source: t/row.test:169
CREATE TABLE t1 (a int, b int, PRIMARY KEY (a,b));
--#
-- source: t/row.test:170
INSERT INTO t1 VALUES (1,1), (2,1), (3,1), (1,2), (3,2), (3,3);
--#
-- source: t/row.test:173
EXPLAIN SELECT * FROM t1 WHERE a=3 AND b=2;
--#
-- source: t/row.test:174
EXPLAIN SELECT * FROM t1 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:175
SELECT * FROM t1 WHERE a=3 and b=2;
--#
-- source: t/row.test:176
SELECT * FROM t1 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:178
CREATE TABLE t2 (a int, b int, c int, PRIMARY KEY (a,b,c));
--#
-- source: t/row.test:179
INSERT INTO t2 VALUES
  (1,1,2), (3,1,3), (1,2,2), (4,4,2),
  (1,1,1), (3,1,1), (1,2,1);
--#
-- source: t/row.test:184
EXPLAIN SELECT * FROM t1,t2 WHERE t1.a=t2.a AND t1.b=t2.b;
--#
-- source: t/row.test:186
EXPLAIN FORMAT=tree SELECT * FROM t1,t2 WHERE t1.a=t2.a AND t1.b=t2.b;
--#
-- source: t/row.test:187
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b);
--#
-- source: t/row.test:189
EXPLAIN FORMAT=tree SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b);
--#
-- source: t/row.test:190
SELECT * FROM t1,t2 WHERE t1.a=t2.a and t1.b=t2.b;
--#
-- source: t/row.test:191
SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b);
--#
-- source: t/row.test:193
EXPLAIN SELECT * FROM t1,t2 WHERE t1.a=t2.a AND t1.b=2;
--#
-- source: t/row.test:194
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,2);
--#
-- source: t/row.test:196
SELECT * FROM t1,t2 WHERE t1.a=1 and t1.b=t2.b;
--#
-- source: t/row.test:197
SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,2);
--#
-- source: t/row.test:199
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b+1);
--#
-- source: t/row.test:200
SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b+1);
--#
-- source: t/row.test:202
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a-1,t1.b)=(t2.a-1,t2.b+1);
--#
-- source: t/row.test:204
SELECT * FROM t1,t2 WHERE (t1.a-1,t1.b)=(t2.a-1,t2.b+1);
--#
-- source: t/row.test:206
EXPLAIN SELECT * FROM t2 WHERE a=3 AND b=2;
--#
-- source: t/row.test:207
EXPLAIN SELECT * FROM t2 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:208
SELECT * FROM t2 WHERE a=3 and b=2;
--#
-- source: t/row.test:209
SELECT * FROM t2 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:211
EXPLAIN SELECT * FROM t1,t2 WHERE t2.a=t1.a AND t2.b=2 AND t2.c=1;
--#
-- source: t/row.test:212
EXPLAIN SELECT * FROM t1,t2 WHERE (t2.a,(t2.b,t2.c))=(t1.a,(2,1));
--#
-- source: t/row.test:214
SELECT * FROM t1,t2 WHERE (t2.a,(t2.b,t2.c))=(t1.a,(2,1));
--#
-- source: t/row.test:216
EXPLAIN SELECT * FROM t1,t2 WHERE t2.a=t1.a AND (t2.b,t2.c)=(2,1);
--#
-- source: t/row.test:218
SELECT * FROM t1,t2 WHERE t2.a=t1.a AND (t2.b,t2.c)=(2,1);
--#
-- source: t/row.test:226
CREATE TABLE t1(
 a int, b int, c int, d int, e int, f int, g int, h int,
 PRIMARY KEY (a,b,c,d,e,f,g)
);
--#
-- source: t/row.test:230
INSERT INTO t1 VALUES (1,2,3,4,5,6,7,99);
--#
-- source: t/row.test:232
SELECT h FROM t1 WHERE (a,b,c,d,e,f,g)=(1,2,3,4,5,6,7);
--#
-- source: t/row.test:234
SET @x:= (SELECT h FROM t1 WHERE (a,b,c,d,e,f,g)=(1,2,3,4,5,6,7));
--#
-- source: t/row.test:235
SELECT @x;
--#
-- source: t/row.test:247
SELECT ROW(a, 1) IN (SELECT SUM(b), 1) FROM t1 GROUP BY a;
--#
-- source: t/row.test:248
SELECT ROW(a, 1) IN (SELECT SUM(b), 3) FROM t1 GROUP BY a;
--#
-- source: t/row.test:263
insert into t1 (a) values('abc');
--#
-- source: t/row.test:264
insert into t2 (c) values('abc');
--#
-- source: t/row.test:265
select * from t1,t2 where (a,b) = (c,d);
--#
-- source: t/row.test:267
select host,user from mysql.user where (host,user) = ('localhost','test');
--#
-- source: t/row.test:273
CREATE TABLE t1 (a TIME NOT NULL, b TINYINT);
--#
-- source: t/row.test:274
INSERT IGNORE INTO t1 VALUES (0, 0),(0, 0);
--#
-- source: t/row.test:275
SELECT 1 FROM t1 WHERE ROW(a, b) >=
ROW('1', (SELECT 1 FROM t1 WHERE a > '1234abc'));
--#
-- source: t/row.test:283
SELECT ROW(1,2) = (SELECT 1,2 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:284
SELECT ROW(1,2) = (SELECT 1,3 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:289
SELECT ROW(1,2) = (SELECT 1,2 FROM t1 WHERE 1 = 0);
--#
-- source: t/row.test:290
SELECT ROW(1,2) = (SELECT 1,3 FROM t1 WHERE 1 = 0);
--#
-- source: t/row.test:291
SELECT i FROM t1 WHERE ROW(1,2) = (SELECT 1,2 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:292
SELECT i FROM t1 WHERE ROW(1,2) = (SELECT 1,3 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:302
CREATE TABLE t1 ( a INT ) ENGINE = INNODB;
--#
-- source: t/row.test:307
SELECT row( 1, 1, 1 ) = row( 1, 1 ) FROM t1 GROUP BY a;
--#
-- source: t/row.test:310
SELECT row( min(a), 1 ) = row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:315
SELECT row( min(a), 1 ) <> row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:320
SELECT row( min(a), 1 ) <=> row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:325
SELECT row( min(a), 1 ) > row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:330
SELECT row( min(a), 1 ) >= row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:335
SELECT row( min(a), 1 ) < row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:340
SELECT row( min(a), 1 ) <= row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:345
SELECT row( row( min(a), 1 ), 1 ) = row( row( a, 1 ), 1 ) AS al
FROM t1 GROUP BY a;
--#
-- source: t/row.test:352
SELECT 1 <=>ALL (SELECT 1);
--#
-- source: t/row.test:361
SELECT ROW(ST_Intersection(POINT(1, 1), 1), (SELECT 1));
--#
-- source: t/row.test:363
SELECT ROW(1, ST_Intersection(POINT(1, 1), 1), (SELECT 1));
--#
-- source: t/row.test:365
SELECT ROW(POW(1000, 1000), (SELECT 1));
--#
-- source: t/row.test:367
SELECT ROW(1, 2, POW(1000, 1000), (SELECT 1));
--#
-- source: t/row.test:372
CREATE TABLE v0(v1 DEC, v2 INT);
--#
-- source: t/row.test:373
INSERT INTO v0 VALUES (64, 93);
--#
-- source: t/row.test:374
CREATE ALGORITHM = TEMPTABLE VIEW v3 AS
SELECT *
FROM v0
WHERE (v1, FALSE) IN
 ((-1, EXISTS (SELECT (-128, 'x', 72) <= (76, 'x', -1))), (-1, 'x'));
--#
-- source: t/rpad.test:4
SELECT RPAD(NULL, 5, 'x') AS result;
--#
-- source: t/rpad.test:5
SELECT RPAD(NULL, NULL, 'x') AS result;
--#
-- source: t/rpad.test:6
SELECT RPAD(NULL, NULL, NULL) AS result;
--#
-- source: t/rpad.test:7
SELECT RPAD('a', NULL, 'x') AS result;
--#
-- source: t/rpad.test:8
SELECT RPAD('a', NULL, NULL) AS result;
--#
-- source: t/rpad.test:9
SELECT RPAD('a', 5, NULL) AS result;
--#
-- source: t/rpad.test:10
SELECT RPAD(NULL, 5, NULL) AS result;
--#
-- source: t/rpad.test:13
SELECT RPAD('a', 0, 'x') AS result;
--#
-- source: t/rpad.test:14
SELECT RPAD('a', 0, '') AS result;
--#
-- source: t/rpad.test:15
SELECT RPAD('', 0, 'x') AS result;
--#
-- source: t/rpad.test:16
SELECT RPAD('', 0, '') AS result;
--#
-- source: t/rpad.test:19
SELECT RPAD('a', -1, 'x');
--#
-- source: t/rpad.test:21
SELECT RPAD('a', -9223372036854775808, 'x');
--#
-- source: t/rpad.test:23
SELECT RPAD('a', -9223372036854775809, 'x');
--#
-- source: t/rpad.test:28
SELECT RPAD('a', 9223372036854775807, 'x');
--#
-- source: t/rpad.test:30
SELECT RPAD('a', 9223372036854775808, 'x');
--#
-- source: t/rpad.test:32
SELECT RPAD('a', 18446744073709551615, 'x');
--#
-- source: t/rpad.test:34
SELECT RPAD('a', 18446744073709551616, 'x');
--#
-- source: t/rpad.test:37
SELECT RPAD('a', 5, '') AS result;
--#
-- source: t/rpad.test:41
SELECT RPAD('12345', 5, 'x');
--#
-- source: t/rpad.test:45
SELECT RPAD('123456787890', 1, 'x');
--#
-- source: t/rpad.test:46
SELECT RPAD('123456787890', 5, 'x');
--#
-- source: t/rpad.test:50
SELECT RPAD('123', 5, 'x');
--#
-- source: t/rpad.test:53
SELECT RPAD('a', 5, 'xy');
--#
-- source: t/rpad.test:59
SELECT RPAD("I LOVE SQL", 20, "");
--#
-- source: t/rpad.test:60
SELECT RPAD("I LOVE SQL in the morning", 20, "");
--#
-- source: t/rpl_lock_backup.test:27
CREATE TEMPORARY TABLE temptable_1 (tt1 int);
--#
-- source: t/rpl_lock_backup.test:28
INSERT INTO temptable_1 SELECT * FROM t1;
--#
-- source: t/rpl_lock_backup.test:29
SELECT * FROM temptable_1;
--#
-- source: t/rpl_lock_backup.test:37
CREATE TABLE testtable_1 (c1 int, c2 varchar(10)) TABLESPACE testtablespace;
--#
-- source: t/rpl_lock_backup.test:43
INSERT INTO testtable_1 VALUES(1,'aaa'),(2,'bbbbbb'),(3,'cccccccc');
--#
-- source: t/rpl_lock_backup.test:44
INSERT INTO testtable_1 VALUES(4,'ddd'),(5,'eeeee'),(3,'fffffff');
--#
-- source: t/rpl_lock_backup.test:45
UPDATE testtable_1 SET c1=11, c2='yyy' WHERE c1=1;
--#
-- source: t/rpl_lock_backup.test:46
DELETE FROM testtable_1 WHERE c2 LIKE "aa";
--#
-- source: t/rpl_lock_backup.test:50
ALTER TABLE testtable_1 ADD INDEX i2(c2);
--#
-- source: t/rpl_lock_backup.test:58
DROP TABLE testtable_1;
--#
-- source: t/rpl_multi_source_mysqldump_slave.test:16
call mtr.add_suppression("Invalid .* username when attempting to connect to the source server");
--#
-- source: t/rpl_multi_source_mysqldump_slave.test:23
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1', SOURCE_LOG_FILE='binlog-ch1.000001', SOURCE_LOG_POS=4 FOR CHANNEL 'ch1';
--#
-- source: t/rpl_multi_source_mysqldump_slave.test:24
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1', SOURCE_LOG_FILE='binlog-ch2.000001', SOURCE_LOG_POS=4 FOR CHANNEL 'ch2';
--#
-- source: t/rpl_multi_source_mysqldump_slave.test:40
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1', SOURCE_LOG_FILE="binlog-default.000001", SOURCE_LOG_POS=4 FOR CHANNEL '';
--#
-- source: t/rpl_password_history.test:12
CREATE USER mohit@localhost IDENTIFIED BY 'mohit' PASSWORD HISTORY 1;
--#
-- source: t/savepoint_debug.test:8
SAVEPOINT save_1;
--#
-- source: t/savepoint_debug.test:9
SET DEBUG="+d,fail_ha_release_savepoint";
--#
-- source: t/savepoint_debug.test:12
SET DEBUG="-d,fail_ha_release_savepoint";
--#
-- source: t/schema.test:25
create schema foo;
--#
-- source: t/schema.test:26
show create schema foo;
--#
-- source: t/schema.test:27
show schemas like 'foo';
--#
-- source: t/schema.test:28
drop schema foo;
--#
-- source: t/schema.test:36
DROP SCHEMA IF EXISTS schema1;
--#
-- source: t/schema.test:44
CREATE SCHEMA schema1;
--#
-- source: t/schema.test:45
CREATE TABLE schema1.t1 (a INT);
--#
-- source: t/schema.test:47
SET autocommit= FALSE;
--#
-- source: t/schema.test:48
INSERT INTO schema1.t1 VALUES (1);
--#
-- source: t/schema.test:62
ALTER SCHEMA schema1 DEFAULT CHARACTER SET utf8mb3;
--#
-- source: t/schema.test:63
SET autocommit= TRUE;
--#
-- source: t/schema.test:87
CREATE TABLE schema1.t1 (id INT);
--#
-- source: t/schema.test:103
CREATE SCHEMA IF NOT EXISTS schema1;
--#
-- source: t/schema.test:123
INSERT INTO db1.t1 VALUES (1), (2);
--#
-- source: t/schema.test:127
HANDLER db1.t1 OPEN;
--#
-- source: t/schema.test:172
CREATE TABLE db1.t1 (id INT);
--#
-- source: t/schema.test:223
SET DEBUG_SYNC= 'acquired_schema_while_acquiring_table SIGNAL acquired WAIT_FOR cont';
--#
-- source: t/schema.test:233
SET DEBUG_SYNC= 'now WAIT_FOR acquired';
--#
-- source: t/schema.test:276
SET DEBUG_SYNC= 'acquired_schema_while_getting_collation SIGNAL acquired WAIT_FOR cont';
--#
-- source: t/schema.test:317
CALL mtr.add_suppression("Failed to find tablespace");
--#
-- source: t/schema.test:318
CALL mtr.add_suppression("Ignoring tablespace");
--#
-- source: t/schema.test:319
CALL mtr.add_suppression("Cannot rename");
--#
-- source: t/schema.test:320
CALL mtr.add_suppression("Cannot calculate");
--#
-- source: t/schema.test:321
CALL mtr.add_suppression("Cannot open datafile");
--#
-- source: t/schema.test:322
CALL mtr.add_suppression("The error means the system cannot find");
--#
-- source: t/schema.test:323
CALL mtr.add_suppression("File ./s/t_innodb.ibd");
--#
-- source: t/schema.test:324
CALL mtr.add_suppression("Operating system error number");
--#
-- source: t/schema.test:338
SHOW CREATE SCHEMA s;
--#
-- source: t/schema.test:341
USE s;
--#
-- source: t/schema.test:344
ALTER SCHEMA s DEFAULT COLLATE= utf8mb3_general_ci;
--#
-- source: t/schema.test:364
CREATE VIEW s.v AS SELECT * FROM mysql.time_zone;
--#
-- source: t/schema.test:381
CREATE TABLE s.t (pk INTEGER PRIMARY KEY) ENGINE= InnoDB;
--#
-- source: t/schema.test:398
CREATE TABLE s.t_innodb (pk INTEGER PRIMARY KEY) ENGINE= InnoDB;
--#
-- source: t/schema.test:415
ALTER TABLE s.t_innodb ADD COLUMN c INTEGER;
--#
-- source: t/schema.test:450
SHOW CREATE TABLE s.t_innodb;
--#
-- source: t/schema.test:483
DROP TABLE s.t_innodb;
--#
-- source: t/schema.test:571
CREATE TABLE db1.t1(id INT, title VARCHAR(100),
                    FULLTEXT fidx(title), PRIMARY KEY(id));
--#
-- source: t/schema.test:576
SET DEBUG_SYNC= 'get_share_before_open SIGNAL wait_share WAIT_FOR continue_insert';
--#
-- source: t/schema.test:577
SET SESSION lock_wait_timeout= 5;
--#
-- source: t/schema.test:582
SET DEBUG_SYNC= 'now WAIT_FOR wait_share';
--#
-- source: t/schema.test:583
SET DEBUG_SYNC= 'get_share_before_COND_open_wait SIGNAL wait_cond WAIT_FOR continue_alter';
--#
-- source: t/schema.test:589
SET DEBUG_SYNC= 'now WAIT_FOR wait_cond';
--#
-- source: t/schema.test:595
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for schema metadata lock" AND
        info = "DROP DATABASE db1";
--#
-- source: t/schema.test:604
SET DEBUG_SYNC= 'now SIGNAL continue_insert';
--#
-- source: t/schema.test:620
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace .*, name '.*', file '.*' is missing!");
--#
-- source: t/schema.test:632
DROP SCHEMA IF EXISTS s1;
--#
-- source: t/schema.test:642
CREATE SCHEMA IF NOT EXISTS s1;
--#
-- source: t/schema.test:652
CREATE SCHEMA bogus__;
--#
-- source: t/schema.test:658
CREATE SCHEMA IF NOT EXISTS bogus__;
--#
-- source: t/schema.test:664
DROP SCHEMA bogus__;
--#
-- source: t/schema.test:670
DROP SCHEMA IF EXISTS bogus__;
--#
-- source: t/schema.test:674
CREATE SCHEMA broken;
--#
-- source: t/schema.test:681
DROP SCHEMA IF EXISTS broken;
--#
-- source: t/schema.test:685
DROP SCHEMA broken;
--#
-- source: t/schema.test:692
CREATE SCHEMA s CHARACTER SET ascii;
--#
-- source: t/schema.test:696
SHOW VARIABLES LIKE 'collation_database';
--#
-- source: t/schema.test:698
ALTER SCHEMA s ENCRYPTION = 'n';
--#
-- source: t/schema.test:715
USE s1;
--#
-- source: t/schema.test:726
CREATE DATABASE test1 COLLATE utf8mb4_bin CHARACTER SET utf8mb4;
--#
-- source: t/schema.test:727
SHOW CREATE DATABASE test1;
--#
-- source: t/schema_myisam.test:36
CREATE TABLE s.t (pk INTEGER PRIMARY KEY);
--#
-- source: t/schema_myisam.test:53
CREATE TABLE s.t_myisam (pk INTEGER PRIMARY KEY);
--#
-- source: t/schema_myisam.test:70
ALTER TABLE s.t_myisam ADD COLUMN c INTEGER;
--#
-- source: t/schema_myisam.test:103
SHOW CREATE TABLE s.t_myisam;
--#
-- source: t/schema_myisam.test:136
DROP TABLE s.t_myisam;
--#
-- source: t/schema_names.test:7
CREATE SCHEMA `aaaaaaaabbbbbbbbccccccccddddddddeeeeeeeeffffffffgggggggghhhhhhhh`;
--#
-- source: t/schema_names.test:8
DROP SCHEMA `aaaaaaaabbbbbbbbccccccccddddddddeeeeeeeeffffffffgggggggghhhhhhhh`;
--#
-- source: t/schema_names.test:11
CREATE SCHEMA `aaaaaaaabbbbbbbbccccccccddddddddeeeeeeeeffffffffgggggggghhhhhhhhx`;
--#
-- source: t/sdi_tablespace.test:13
CREATE TABLE t1 (a INT NOT NULL, PRIMARY KEY(a));
--#
-- source: t/sdi_tablespace.test:14
CREATE TABLE t2 (a INT NOT NULL, PRIMARY KEY(a));
--#
-- source: t/sdi_tablespace.test:18
CREATE SCHEMA src;
--#
-- source: t/sdi_tablespace.test:19
USE src;
--#
-- source: t/sdi_tablespace.test:20
CREATE TABLE src_t1(c1 INT);
--#
-- source: t/sdi_tablespace.test:21
INSERT INTO src_t1 VALUES (0), (1), (2);
--#
-- source: t/sdi_tablespace.test:29
INSERT INTO src_t2 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/sdi_tablespace.test:30
SELECT c1 FROM src_t2 ORDER BY c1;
--#
-- source: t/sdi_tablespace.test:33
CREATE SCHEMA dst;
--#
-- source: t/sdi_tablespace.test:34
USE dst;
--#
-- source: t/sdi_tablespace.test:35
CREATE TABLE dst_t1(c1 INT);
--#
-- source: t/sdi_tablespace.test:43
INSERT INTO dst_t2 VALUES (1), (2), (3);
--#
-- source: t/sdi_tablespace.test:44
INSERT INTO dst_t2 VALUES (7), (8), (9);
--#
-- source: t/sdi_tablespace.test:45
SELECT c1 FROM dst_t2 ORDER BY c1;
--#
-- source: t/sdi_tablespace.test:55
/last_altered.*/LAST_ALTERED/ /id.*/ID/ /\/\//\//;
--#
-- source: t/sdi_tablespace.test:74
ALTER TABLE pt1 EXCHANGE PARTITION p1 WITH TABLE t1;
--#
-- source: t/sdi_tablespace.test:77
ALTER TABLE pt1 EXCHANGE PARTITION p2 with TABLE t2;
--#
-- source: t/sdi_tablespace.test:82
FLUSH TABLES src_t1 FOR EXPORT;
--#
-- source: t/sdi_tablespace.test:90
FLUSH TABLES src_t2 FOR EXPORT;
--#
-- source: t/sdi_tablespace.test:110
LOCK TABLES dst_t1 WRITE;
--#
-- source: t/sdi_tablespace.test:111
ALTER TABLE dst_t1 DISCARD TABLESPACE;
--#
-- source: t/sdi_tablespace.test:116
ALTER TABLE dst_t1 IMPORT TABLESPACE;
--#
-- source: t/sdi_tablespace.test:119
LOCK TABLES dst_t2 WRITE;
--#
-- source: t/sdi_tablespace.test:131
SELECT * FROM dst_t2 ORDER BY c1;
--#
-- source: t/sdi_tablespace.test:133
LOCK TABLES dst.dst_t2 WRITE;
--#
-- source: t/sdi_tablespace.test:179
DROP TABLE src_t1;
--#
-- source: t/sdi_tablespace.test:180
DROP TABLE src_t2;
--#
-- source: t/sdi_tablespace.test:183
DROP TABLE dst_t1;
--#
-- source: t/sdi_tablespace.test:184
DROP TABLE dst_t2;
--#
-- source: t/sdi_tablespace.test:187
DROP SCHEMA src;
--#
-- source: t/sdi_tablespace.test:188
DROP SCHEMA dst;
--#
-- source: t/sdi_tablespace.test:189
DROP TABLE pt1;
--#
-- source: t/secure_file_priv_win.test:9
CREATE TABLE t1 (c1 longtext);
--#
-- source: t/secure_file_priv_win.test:10
INSERT INTO t1 values ('a');
--#
-- source: t/secure_file_priv_win.test:20
show global variables like 'secure_file_priv';
--#
-- source: t/select_count.test:18
CREATE TABLE t_myisam(c1 INT NOT NULL PRIMARY KEY,
                      c2 INT NOT NULL DEFAULT 1,
                      c3 char(20),
                      KEY c3_idx(c3)) ENGINE=MYISAM;
--#
-- source: t/select_count.test:23
INSERT INTO t_myisam(c1) VALUES (1), (2);
--#
-- source: t/select_count.test:24
ANALYZE TABLE t_myisam;
--#
-- source: t/select_count.test:52
SHOW STATUS LIKE 'Handler_%';
--#
-- source: t/select_count.test:77
CREATE TABLE t_nopk(c1 INT NOT NULL , c2 INT NOT NULL)ENGINE=INNODB;
--#
-- source: t/select_count.test:78
INSERT INTO t_nopk SELECT c1, c2 FROM t_innodb;
--#
-- source: t/select_count.test:79
ANALYZE TABLE t_nopk;
--#
-- source: t/select_count.test:80
SHOW CREATE TABLE t_nopk;
--#
-- source: t/select_count.test:91
CREATE INDEX c2_idx on t_nopk(c2);
--#
-- source: t/select_count.test:101
DROP TABLE t_nopk;
--#
-- source: t/select_count.test:105
CREATE TABLE t_innodb_nopk_sk(c1 INT NOT NULL,
                              c2 INT NOT NULL, KEY c2_idx(c2))ENGINE=INNODB;
--#
-- source: t/select_count.test:107
CREATE TABLE t_innodb_pk_nosk(c1 INT NOT NULL PRIMARY KEY,
                              c2 INT NOT NULL)ENGINE=INNODB;
--#
-- source: t/select_count.test:109
CREATE TABLE t_innodb_nopk_nosk(c1 INT NOT NULL,
                                c2 INT NOT NULL)ENGINE=INNODB;
--#
-- source: t/select_count.test:111
INSERT INTO t_innodb_nopk_sk(c1,c2) VALUES (1, 1), (2,2), (3,3);
--#
-- source: t/select_count.test:112
INSERT INTO t_innodb_pk_nosk(c1,c2) SELECT * FROM t_innodb_nopk_sk;
--#
-- source: t/select_count.test:113
INSERT INTO t_innodb_nopk_nosk(c1,c2) SELECT * FROM t_innodb_nopk_sk;
--#
-- source: t/select_count.test:114
ANALYZE TABLE t_innodb_nopk_sk, t_innodb_pk_nosk, t_innodb_nopk_nosk;
--#
-- source: t/select_count.test:148
DROP TABLE t_innodb_pk_nosk, t_innodb_nopk_sk, t_innodb_nopk_nosk;
--#
-- source: t/select_count.test:151
CREATE TABLE t_heap(c1 INT NOT NULL PRIMARY KEY,
                      c2 INT NOT NULL,
                      c3 char(20)) ENGINE=HEAP;
--#
-- source: t/select_count.test:154
CREATE TABLE t_archive(c1 INT NOT NULL, c2 char(20)) ENGINE=ARCHIVE;
--#
-- source: t/select_count.test:156
INSERT INTO t_heap SELECT * FROM t_innodb WHERE c1 > 1;
--#
-- source: t/select_count.test:157
INSERT INTO t_archive SELECT c1, c3 FROM t_innodb WHERE c1 > 1;
--#
-- source: t/select_count.test:188
DROP TABLE t_archive, t_heap;
--#
-- source: t/select_count.test:213
SELECT COUNT(*) FROM (SELECT DISTINCT c1 FROM t_myisam) dt, t_myisam;
--#
-- source: t/select_count.test:216
SET @s =1;
--#
-- source: t/select_count.test:217
SELECT @s, COUNT(*) FROM t_innodb;
--#
-- source: t/select_count.test:221
SELECT 1 AS c1, (SELECT COUNT(*) FROM t_innodb HAVING c1 > 0) FROM DUAL;
--#
-- source: t/select_count.test:222
SELECT 1 FROM t_innodb HAVING COUNT(*) > 1;
--#
-- source: t/select_count.test:224
SELECT COUNT(*) c FROM t_innodb HAVING c > 1;
--#
-- source: t/select_count.test:226
SELECT COUNT(*) c FROM t_innodb HAVING c > 7;
--#
-- source: t/select_count.test:230
EXPLAIN FORMAT=tree SELECT COUNT(*) c FROM t_innodb HAVING c > 7;
--#
-- source: t/select_count.test:233
EXPLAIN FORMAT=tree SELECT COUNT(*) c FROM t_myisam HAVING c > 7;
--#
-- source: t/select_count.test:236
SELECT COUNT(*) c FROM t_innodb LIMIT 10 OFFSET 5;
--#
-- source: t/select_count.test:242
SELECT SQL_BIG_RESULT COUNT(*) FROM t_innodb;
--#
-- source: t/select_count.test:243
SELECT SQL_BIG_RESULT COUNT(*) FROM t_innodb, t_myisam;
--#
-- source: t/select_count.test:249
SELECT   -(t1.c1 + t2.c1) FROM t_innodb t1, t_innodb t2
UNION ALL SELECT COUNT(*) FROM t_innodb;
--#
-- source: t/select_count.test:252
DROP TABLE t_innodb, t_myisam;
--#
-- source: t/select_distinct_debug.test:9
CREATE TABLE t1 (
  a1 CHAR(64),
  a2 CHAR(64),
  b CHAR(16),
  c CHAR(16) NOT NULL,
  d CHAR(16),
  dummy CHAR(248) DEFAULT ' '
  );
--#
-- source: t/select_distinct_debug.test:18
INSERT INTO t1 (a1, a2, b, c, d) VALUES
('a','a','a','a111','xy1'),('a','a','a','b111','xy2'),('a','a','a','c111','xy3'),('a','a','a','d111','xy4'),
('a','a','b','e112','xy1'),('a','a','b','f112','xy2'),('a','a','b','g112','xy3'),('a','a','b','h112','xy4'),
('a','b','a','i121','xy1'),('a','b','a','j121','xy2'),('a','b','a','k121','xy3'),('a','b','a','l121','xy4'),
('a','b','b','m122','xy1'),('a','b','b','n122','xy2'),('a','b','b','o122','xy3'),('a','b','b','p122','xy4'),
('b','a','a','a211','xy1'),('b','a','a','b211','xy2'),('b','a','a','c211','xy3'),('b','a','a','d211','xy4'),
('b','a','b','e212','xy1'),('b','a','b','f212','xy2'),('b','a','b','g212','xy3'),('b','a','b','h212','xy4'),
('b','b','a','i221','xy1'),('b','b','a','j221','xy2'),('b','b','a','k221','xy3'),('b','b','a','l221','xy4'),
('b','b','b','m222','xy1'),('b','b','b','n222','xy2'),('b','b','b','o222','xy3'),('b','b','b','p222','xy4'),
('c','a','a','a311','xy1'),('c','a','a','b311','xy2'),('c','a','a','c311','xy3'),('c','a','a','d311','xy4'),
('c','a','b','e312','xy1'),('c','a','b','f312','xy2'),('c','a','b','g312','xy3'),('c','a','b','h312','xy4'),
('c','b','a','i321','xy1'),('c','b','a','j321','xy2'),('c','b','a','k321','xy3'),('c','b','a','l321','xy4'),
('c','b','b','m322','xy1'),('c','b','b','n322','xy2'),('c','b','b','o322','xy3'),('c','b','b','p322','xy4'),
('d','a','a','a411','xy1'),('d','a','a','b411','xy2'),('d','a','a','c411','xy3'),('d','a','a','d411','xy4'),
('d','a','b','e412','xy1'),('d','a','b','f412','xy2'),('d','a','b','g412','xy3'),('d','a','b','h412','xy4'),
('d','b','a','i421','xy1'),('d','b','a','j421','xy2'),('d','b','a','k421','xy3'),('d','b','a','l421','xy4'),
('d','b','b','m422','xy1'),('d','b','b','n422','xy2'),('d','b','b','o422','xy3'),('d','b','b','p422','xy4'),
('a','a','a','a111','xy1'),('a','a','a','b111','xy2'),('a','a','a','c111','xy3'),('a','a','a','d111','xy4'),
('a','a','b','e112','xy1'),('a','a','b','f112','xy2'),('a','a','b','g112','xy3'),('a','a','b','h112','xy4'),
('a','b','a','i121','xy1'),('a','b','a','j121','xy2'),('a','b','a','k121','xy3'),('a','b','a','l121','xy4'),
('a','b','b','m122','xy1'),('a','b','b','n122','xy2'),('a','b','b','o122','xy3'),('a','b','b','p122','xy4'),
('b','a','a','a211','xy1'),('b','a','a','b211','xy2'),('b','a','a','c211','xy3'),('b','a','a','d211','xy4'),
('b','a','b','e212','xy1'),('b','a','b','f212','xy2'),('b','a','b','g212','xy3'),('b','a','b','h212','xy4'),
('b','b','a','i221','xy1'),('b','b','a','j221','xy2'),('b','b','a','k221','xy3'),('b','b','a','l221','xy4'),
('b','b','b','m222','xy1'),('b','b','b','n222','xy2'),('b','b','b','o222','xy3'),('b','b','b','p222','xy4'),
('c','a','a','a311','xy1'),('c','a','a','b311','xy2'),('c','a','a','c311','xy3'),('c','a','a','d311','xy4'),
('c','a','b','e312','xy1'),('c','a','b','f312','xy2'),('c','a','b','g312','xy3'),('c','a','b','h312','xy4'),
('c','b','a','i321','xy1'),('c','b','a','j321','xy2'),('c','b','a','k321','xy3'),('c','b','a','l321','xy4'),
('c','b','b','m322','xy1'),('c','b','b','n322','xy2'),('c','b','b','o322','xy3'),('c','b','b','p322','xy4'),
('d','a','a','a411','xy1'),('d','a','a','b411','xy2'),('d','a','a','c411','xy3'),('d','a','a','d411','xy4'),
('d','a','b','e412','xy1'),('d','a','b','f412','xy2'),('d','a','b','g412','xy3'),('d','a','b','h412','xy4'),
('d','b','a','i421','xy1'),('d','b','a','j421','xy2'),('d','b','a','k421','xy3'),('d','b','a','l421','xy4'),
('d','b','b','m422','xy1'),('d','b','b','n422','xy2'),('d','b','b','o422','xy3'),('d','b','b','p422','xy4');
--#
-- source: t/select_distinct_debug.test:52
CREATE INDEX idx_t1_0 ON t1 (a1);
--#
-- source: t/select_distinct_debug.test:53
CREATE INDEX idx_t1_1 ON t1 (a1,a2,b,c);
--#
-- source: t/select_distinct_debug.test:54
CREATE INDEX idx_t1_2 on t1 (a1,a2,b);
--#
-- source: t/select_distinct_debug.test:55
SET SESSION DEBUG="+d,force_lis_for_group_by";
--#
-- source: t/select_distinct_debug.test:70
SELECT @@innodb_purge_stop_now INTO @old_val;
--#
-- source: t/select_distinct_debug.test:73
DELETE FROM t1 WHERE a1 = 'b';
--#
-- source: t/select_distinct_debug.test:75
SELECT DISTINCT a1
FROM t1
WHERE a1 IN ('a', 'd')
    AND a2 = 'b';
--#
-- source: t/select_distinct_debug.test:80
SET SESSION DEBUG="-d,force_lis_for_group_by";
--#
-- source: t/select_for_update.test:10
create procedure p1()
begin
  declare counter integer default 0;
  declare continue handler for sqlexception begin set counter = counter + 1;end;
  repeat
   if rand()>0.5 then start transaction; end if;
   if rand()>0.5 then select count(*) from t1 for update; end if;
   update t1 set a = 1 where a >= 0;
   set counter = counter + 1;
  until counter >= 50 end repeat;
end $
delimiter ;$

--enable_connect_log
--connect(con1, localhost, root)
--disable_result_log
--send call p1();   
--connection default
call p1();
--connection con1
--echo reap
--reap
--echo reap done
--disconnect con1
--source include/wait_until_disconnected.inc 
--enable_result_log
--connection default
--disable_connect_log

drop procedure p1;
drop table t1;
--#
-- source: t/select_found.test:10
create table t1 (a int not null auto_increment, b int not null, primary key(a));
--#
-- source: t/select_found.test:11
insert into t1 (b) values (2),(3),(5),(5),(5),(6),(7),(9);
--#
-- source: t/select_found.test:14
select SQL_CALC_FOUND_ROWS * from t1 limit 1;
--#
-- source: t/select_found.test:16
select SQL_BUFFER_RESULT SQL_CALC_FOUND_ROWS * from t1 limit 1;
--#
-- source: t/select_found.test:18
select SQL_CALC_FOUND_ROWS * from t1 order by b desc limit 1;
--#
-- source: t/select_found.test:20
select SQL_CALC_FOUND_ROWS distinct b from t1 limit 1;
--#
-- source: t/select_found.test:22
select SQL_CALC_FOUND_ROWS b,count(*) as c from t1 group by b order by c desc limit 1;
--#
-- source: t/select_found.test:24
select SQL_CALC_FOUND_ROWS * from t1 left join t1 as t2 on (t1.b=t2.a) limit 2,1;
--#
-- source: t/select_found.test:30
EXPLAIN FORMAT=tree select SQL_CALC_FOUND_ROWS * from t1 limit 10 offset 100;
--#
-- source: t/select_found.test:31
select SQL_CALC_FOUND_ROWS * from t1 limit 10 offset 100;
--#
-- source: t/select_found.test:39
create table t1 (a int not null primary key);
--#
-- source: t/select_found.test:41
select sql_calc_found_rows a from t1 where a in (1,2,3) order by a desc limit 0,2;
--#
-- source: t/select_found.test:42
select FOUND_ROWS();
--#
-- source: t/select_found.test:43
select sql_calc_found_rows a from t1 where a in (1,2,3) order by a+2 desc limit 0,2;
--#
-- source: t/select_found.test:51
CREATE TABLE t1 (
`id` smallint(5) unsigned NOT NULL auto_increment,
`kid` smallint(5) unsigned NOT NULL default '0',
PRIMARY KEY (`id`),
KEY `kid` (`kid`)
) charset utf8mb4;
--#
-- source: t/select_found.test:58
CREATE TABLE t2 (
  id smallint(5) unsigned NOT NULL auto_increment,
  name varchar(50) NOT NULL default '',
  email varchar(50) NOT NULL default '',
  PRIMARY KEY  (id),
  UNIQUE KEY e_n (email,name)
) charset utf8mb4;
--#
-- source: t/select_found.test:89
SELECT SQL_CALC_FOUND_ROWS DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL order by email LIMIT 10;
--#
-- source: t/select_found.test:92
SELECT DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL LIMIT 10;
--#
-- source: t/select_found.test:93
SELECT DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL ORDER BY email LIMIT 10;
--#
-- source: t/select_found.test:94
INSERT INTO `t1` (`id`, `kid`) VALUES ('0', '150');
--#
-- source: t/select_found.test:96
SELECT SQL_CALC_FOUND_ROWS DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL LIMIT 10;
--#
-- source: t/select_found.test:105
CREATE TABLE `t1` (
  `titre` char(80) NOT NULL default '',
  `numeropost` mediumint(8) unsigned NOT NULL auto_increment,
  `maxnumrep` int(10) unsigned NOT NULL default '0',
  PRIMARY KEY  (`numeropost`),
  KEY `maxnumrep` (`maxnumrep`)
) ENGINE=MyISAM ROW_FORMAT=FIXED;
--#
-- source: t/select_found.test:112
INSERT INTO t1 (titre,maxnumrep) VALUES
('test1','1'),('test2','2'),('test3','3');
--#
-- source: t/select_found.test:114
SELECT SQL_CALC_FOUND_ROWS titre,numeropost,maxnumrep FROM t1 WHERE numeropost IN (1,2) ORDER BY maxnumrep DESC LIMIT 0, 1;
--#
-- source: t/select_found.test:116
SELECT SQL_CALC_FOUND_ROWS 1 FROM (SELECT 1) as a LIMIT 0;
--#
-- source: t/select_found.test:118
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE numeropost > 1  LIMIT 0;
--#
-- source: t/select_found.test:120
SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 0;
--#
-- source: t/select_found.test:122
SELECT SQL_CALC_FOUND_ROWS * FROM t1 ORDER BY numeropost  LIMIT 0;
--#
-- source: t/select_found.test:130
create table t1 (id int, primary key (id));
--#
-- source: t/select_found.test:132
select SQL_CALC_FOUND_ROWS * from t1 where id > 3 limit 0, 1;
--#
-- source: t/select_found.test:134
select SQL_CALC_FOUND_ROWS * from t1 where id > 3 AND 1=2 limit 0, 1;
--#
-- source: t/select_found.test:136
select SQL_CALC_FOUND_ROWS * from t1 where id > 6 limit 0, 1;
--#
-- source: t/select_found.test:146
CREATE TABLE t1 ( a int not null, b int not null, KEY ab(a,b) );
--#
-- source: t/select_found.test:147
INSERT INTO t1 VALUES ( 47,    1  );
--#
-- source: t/select_found.test:148
INSERT INTO t1 VALUES ( 70,    1  );
--#
-- source: t/select_found.test:149
SELECT * FROM t1
WHERE
(
 ( b =1 AND a BETWEEN 14 AND 21 ) OR
 ( b =2 AND a BETWEEN 16 AND 18 ) OR
 ( b =3 AND a BETWEEN 15 AND 19 )
);
--#
-- source: t/select_found.test:160
CREATE TABLE t1 ( a integer, u varchar(15), r integer, key uao_idx( r, a, u));
--#
-- source: t/select_found.test:161
DELETE  FROM t1
WHERE (  r = 1 AND a IN ( 1, 2    ) AND ( u = 'w'   OR u LIKE 'w/%'   ) )
   OR (  r = 1 AND a IN (       3 ) AND ( u = 'w/U' OR u LIKE 'w/U/%' ) )
   OR (  r = 1 AND a IN ( 1, 2, 3 ) AND ( u = 'w'                     ) );
--#
-- source: t/select_found.test:171
CREATE TABLE t1 (a VARCHAR(16), UNIQUE(a));
--#
-- source: t/select_found.test:172
INSERT INTO t1 VALUES ('1'), ('2'), ('3');
--#
-- source: t/select_found.test:173
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a = '2' LIMIT 0, 1;
--#
-- source: t/select_found.test:182
INSERT INTO t1 VALUES (0), (0), (1), (2);
--#
-- source: t/select_found.test:183
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a = 0 GROUP BY a HAVING a > 10;
--#
-- source: t/select_found.test:191
SELECT 'foo';
--#
-- source: t/select_found.test:193
SELECT SQL_CALC_FOUND_ROWS 'foo';
--#
-- source: t/select_found.test:195
SELECT SQL_CALC_FOUND_ROWS 'foo' limit 0;
--#
-- source: t/select_found.test:199
SELECT SQL_CALC_FOUND_ROWS 'foo' UNION SELECT 'bar' LIMIT 0;
--#
-- source: t/select_found.test:207
INSERT INTO t1 VALUES (1,2), (1,3), (1,4), (1,5);
--#
-- source: t/select_found.test:208
SELECT SQL_CALC_FOUND_ROWS DISTINCT 'a' FROM t1 GROUP BY b LIMIT 2;
--#
-- source: t/select_found.test:222
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 2 OFFSET 2)
UNION ALL
(SELECT 1 FROM t1 WHERE FALSE);
--#
-- source: t/select_found.test:233
CREATE TABLE t1 (c1 int) ;
--#
-- source: t/select_found.test:236
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE false LIMIT 8, 1)
UNION ALL
(SELECT * FROM t1 LIMIT 4, 4);
--#
-- source: t/select_safe.test:9
SET SQL_SAFE_UPDATES=1,SQL_SELECT_LIMIT=4, MAX_JOIN_SIZE=8;
--#
-- source: t/select_safe.test:10
create table t1 (a int auto_increment primary key, b char(20)) charset utf8mb4;
--#
-- source: t/select_safe.test:11
insert into t1 values(1,"test");
--#
-- source: t/select_safe.test:12
SELECT SQL_BUFFER_RESULT * from t1;
--#
-- source: t/select_safe.test:13
update t1 set b="a" where a=1;
--#
-- source: t/select_safe.test:15
insert into t1 values(1,"test"),(2,"test2");
--#
-- source: t/select_safe.test:18
select 1 from t1,t1 as t2,t1 as t3;
--#
-- source: t/select_safe.test:22
update t1 set b="a";
--#
-- source: t/select_safe.test:24
update t1 set b="a" where b="test";
--#
-- source: t/select_safe.test:28
delete from t1 where b="test";
--#
-- source: t/select_safe.test:30
delete from t1 where a+0=1;
--#
-- source: t/select_safe.test:35
select 1 from t1,t1 as t2,t1 as t3,t1 as t4,t1 as t5, t1 as t6;
--#
-- source: t/select_safe.test:43
update t1 set b="a" limit 1;
--#
-- source: t/select_safe.test:44
update t1 set b="a" where b="b" limit 2;
--#
-- source: t/select_safe.test:45
delete from t1 where b="test" limit 1;
--#
-- source: t/select_safe.test:46
delete from t1 where a+0=1 limit 2;
--#
-- source: t/select_safe.test:50
alter table t1 add key b (b);
--#
-- source: t/select_safe.test:51
SET MAX_JOIN_SIZE=1;
--#
-- source: t/select_safe.test:52
SELECT @@MAX_JOIN_SIZE, @@SQL_BIG_SELECTS;
--#
-- source: t/select_safe.test:53
insert into t1 values (null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a");
--#
-- source: t/select_safe.test:55
SELECT * from t1 order by a;
--#
-- source: t/select_safe.test:56
SET SQL_BIG_SELECTS=1;
--#
-- source: t/select_safe.test:61
SET MAX_JOIN_SIZE=DEFAULT;
--#
-- source: t/select_safe.test:70
explain select STRAIGHT_JOIN * from t1,t1 as t2 where t1.b=t2.b;
--#
-- source: t/select_safe.test:71
set MAX_SEEKS_FOR_KEY=1;
--#
-- source: t/select_safe.test:73
SET MAX_SEEKS_FOR_KEY=DEFAULT;
--#
-- source: t/select_safe.test:86
set local  max_join_size=4;
--#
-- source: t/select_safe.test:87
select * from (select * from t1) x;
--#
-- source: t/select_safe.test:89
set max_join_size=3;
--#
-- source: t/select_safe.test:93
set local  max_join_size=1;
--#
-- source: t/select_safe.test:95
select * from (select a.a as aa, b.a as ba from t1 a, t1 b) x;
--#
-- source: t/select_safe.test:100
select * from (select 1 union select 2 union select 3) x;
--#
-- source: t/select_safe.test:103
SET SQL_SAFE_UPDATES=0,SQL_SELECT_LIMIT=DEFAULT, MAX_JOIN_SIZE=DEFAULT;
--#
-- source: t/select_safe.test:111
CREATE TABLE t1 (c1 INT NOT NULL, c2 VARCHAR(200) NOT NULL,
                 UNIQUE KEY idx1 (c1), UNIQUE KEY idx2 (c2));
--#
-- source: t/select_safe.test:113
CREATE TABLE t2 (c1 INT NOT NULL, c2 VARCHAR(200) NOT NULL,
                 UNIQUE KEY idx1 (c1));
--#
-- source: t/select_safe.test:115
INSERT INTO t1 VALUES (1, 'a'), (2, 'b'), (3, 'c'), (4, 'd');
--#
-- source: t/select_safe.test:116
INSERT INTO t2 VALUES (11, 'a'), (12, 'b'), (3, 'c'), (14, 'd');
--#
-- source: t/select_safe.test:121
SET RANGE_OPTIMIZER_MAX_MEM_SIZE= 1;
--#
-- source: t/select_safe.test:150
SET RANGE_OPTIMIZER_MAX_MEM_SIZE= default;
--#
-- source: t/select_safe.test:183
SET sql_log_bin= 0;
--#
-- source: t/select_safe.test:186
SET sql_log_bin= default;
--#
-- source: t/select_safe.test:196
CREATE TABLE t1(id INT PRIMARY KEY, x INT);
--#
-- source: t/select_safe.test:197
INSERT INTO t1
WITH RECURSIVE qn AS (SELECT 1 AS n UNION ALL SELECT 1+n FROM qn WHERE n < 100)
SELECT n, n FROM qn;
--#
-- source: t/select_safe.test:202
CREATE TABLE t2(id INT PRIMARY KEY, x INT);
--#
-- source: t/select_safe.test:203
INSERT INTO t2 SELECT * FROM t1 WHERE id <= 10;
--#
-- source: t/select_safe.test:208
SELECT  
COUNT(*) FROM t1, t2 WHERE t1.x = t2.x;
--#
-- source: t/select_safe.test:218
SELECT  
COUNT(*) FROM t1, t2 WHERE t1.id = t2.x;
--#
-- source: t/select_safe.test:225
SELECT   COUNT(x) FROM t1
UNION ALL SELECT COUNT(x) FROM t2;
--#
-- source: t/select_safe.test:227
SELECT   COUNT(x) FROM t1
UNION SELECT COUNT(x) FROM t2;
--#
-- source: t/select_safe.test:244
SELECT   COUNT(*) FROM t1, t2
WHERE t1.x=t2.x AND (SELECT MAX(t1.id+t2.id+t3.id) FROM t2 AS t3);
--#
-- source: t/select_safe.test:253
SET max_join_size = 1111;
--#
-- source: t/select_safe.test:259
SET max_join_size = 10111;
--#
-- source: t/select_safe.test:262
SELECT COUNT(*) FROM t1 LEFT JOIN t2
ON t1.x=t2.x AND (SELECT MAX(t1.id+t2.id+t3.id) FROM t2 AS t3);
--#
-- source: t/select_safe.test:264
SET max_join_size = @@max_join_size - 2;
--#
-- source: t/select_safe.test:268
SET max_join_size = DEFAULT;
--#
-- source: t/select_safe.test:273
SET max_join_size = 120;
--#
-- source: t/select_safe.test:279
SET max_join_size = @@max_join_size - 10;
--#
-- source: t/select_safe.test:282
SELECT COUNT(*) FROM t1, t2
WHERE t1.x=t2.x AND (SELECT DISTINCT t3.x>0 FROM t2 AS t3);
--#
-- source: t/select_safe.test:284
SET max_join_size = @@max_join_size - 1;
--#
-- source: t/select_safe.test:292
SELECT   COUNT(*) FROM
(SELECT DISTINCT x FROM t1) AS dt1,
(SELECT DISTINCT x FROM t2) AS dt2 WHERE dt1.x=dt2.x;
--#
-- source: t/select_safe.test:303
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT, x INT, y INT, KEY (x));
--#
-- source: t/select_safe.test:304
INSERT INTO t(x, y) VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
                           (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/select_safe.test:306
INSERT INTO t(x, y) SELECT x, y FROM t;
--#
-- source: t/select_safe.test:312
SET max_join_size = 9;
--#
-- source: t/select_safe.test:314
SELECT 1 FROM t LIMIT 10;
--#
-- source: t/select_safe.test:316
SELECT x FROM t ORDER BY x LIMIT 10;
--#
-- source: t/select_safe.test:318
SELECT * FROM t ORDER BY id LIMIT 10;
--#
-- source: t/select_safe.test:320
SET max_join_size = 10;
--#
-- source: t/select_safe.test:343
SET max_join_size = 29;
--#
-- source: t/select_safe.test:348
SET max_join_size = 79;
--#
-- source: t/select_safe.test:352
SELECT 1 FROM t WHERE y = 3 ORDER BY x LIMIT 3;
--#
-- source: t/select_safe.test:353
SET max_join_size = @@max_join_size + 1;
--#
-- source: t/select_safe.test:358
SELECT   y FROM t ORDER BY y LIMIT 10;
--#
-- source: t/select_safe.test:366
SELECT SUM(y) FROM t LIMIT 10;
--#
-- source: t/select_safe.test:368
SELECT SUM(y) FROM t GROUP BY x LIMIT 10;
--#
-- source: t/select_safe.test:370
SELECT SUM(x) FROM t GROUP BY y LIMIT 10;
--#
-- source: t/select_safe.test:372
SET max_join_size = 80;
--#
-- source: t/select_safe.test:380
SET max_join_size = 6;
--#
-- source: t/select_safe.test:382
(SELECT 1 FROM t LIMIT 3) UNION DISTINCT (SELECT 1 FROM t LIMIT 4);
--#
-- source: t/select_safe.test:384
(SELECT 1 FROM t LIMIT 3) UNION DISTINCT (SELECT 1 FROM t LIMIT 4) LIMIT 1;
--#
-- source: t/select_safe.test:386
(SELECT 1 FROM t LIMIT 3) UNION ALL (SELECT 1 FROM t LIMIT 4);
--#
-- source: t/select_safe.test:388
(SELECT 1 FROM t LIMIT 3) UNION ALL (SELECT 1 FROM t LIMIT 4) LIMIT 10;
--#
-- source: t/select_safe.test:390
SET max_join_size = 7;
--#
-- source: t/select_safe.test:398
SET max_join_size = 4;
--#
-- source: t/select_safe.test:400
(SELECT 1 FROM t LIMIT 3) UNION ALL (SELECT 1 FROM t LIMIT 4) LIMIT 5;
--#
-- source: t/select_safe.test:401
SET max_join_size = 5;
--#
-- source: t/select_safe.test:412
SET max_join_size = 17;
--#
-- source: t/select_safe.test:414
SELECT 1 FROM t AS t1, t AS t2 WHERE t1.x = t2.x LIMIT 16;
--#
-- source: t/select_safe.test:421
SET max_join_size = 81;
--#
-- source: t/select_safe.test:423
SELECT 1 FROM t AS t1, t AS t2 WHERE t1.y = t2.y LIMIT 16;
--#
-- source: t/sensitive_variables_permission.test:12
CREATE USER wl13469_no_privilege;
--#
-- source: t/sensitive_variables_permission.test:21
SELECT @@global.test_component.sensitive_string_1;
--#
-- source: t/sensitive_variables_permission.test:24
SELECT @@session.test_component.sensitive_string_1;
--#
-- source: t/sensitive_variables_permission.test:27
SELECT @@global.test_component.sensitive_ro_string_1;
--#
-- source: t/sensitive_variables_permission.test:30
SELECT @@session.test_component.sensitive_ro_string_1;
--#
-- source: t/sensitive_variables_permission.test:57
SELECT @@session.session_track_system_variables INTO @save_session_track_system_variables;
--#
-- source: t/sensitive_variables_permission.test:58
SELECT @@session.autocommit INTO @save_session_autocommit;
--#
-- source: t/sensitive_variables_permission.test:60
SET @@session.session_track_system_variables='autocommit, debug_sensitive_session_string';
--#
-- source: t/sensitive_variables_permission.test:61
SET @@session.autocommit= 1;
--#
-- source: t/sensitive_variables_permission.test:62
SET @@session.autocommit= 0;
--#
-- source: t/sensitive_variables_permission.test:65
SET @@session.debug_sensitive_session_string= "haha";
--#
-- source: t/sensitive_variables_permission.test:68
SET @@session.autocommit= @save_session_autocommit;
--#
-- source: t/sensitive_variables_permission.test:69
SET @@session.session_track_system_variables= @save_session_track_system_variables;
--#
-- source: t/sensitive_variables_permission.test:73
DROP USER wl13469_no_privilege;
--#
-- source: t/sensitive_variables_permission.test:79
CREATE USER wl13469_with_privilege;
--#
-- source: t/sensitive_variables_permission.test:80
GRANT SENSITIVE_VARIABLES_OBSERVER ON *.* TO wl13469_with_privilege;
--#
-- source: t/sensitive_variables_permission.test:173
SELECT @@session.debug_sensitive_session_string INTO @save_debug_sensitive_session_string;
--#
-- source: t/sensitive_variables_permission.test:180
SET @@session.debug_sensitive_session_string= "hoho";
--#
-- source: t/sensitive_variables_permission.test:183
SET @@session.debug_sensitive_session_string = @save_debug_sensitive_session_string;
--#
-- source: t/sensitive_variables_permission.test:188
DROP USER wl13469_with_privilege;
--#
-- source: t/sensitive_variables_persistence_without_keyring.test:8
call mtr.add_suppression("Persisting SENSITIVE variables in encrypted form requires keyring component loaded through manifest file.");
--#
-- source: t/sensitive_variables_persistence_without_keyring.test:9
call mtr.add_suppression("Cannot persist SENSITIVE system variables because keyring component support is unavailable and persist_sensitive_variables_in_plaintext is set to OFF.");
--#
-- source: t/sensitive_variables_persistence_without_keyring.test:25
SELECT @@global.persist_sensitive_variables_in_plaintext;
--#
-- source: t/sensitive_variables_persistence_without_keyring.test:77
SELECT a.variable_name, b.variable_value, a.variable_source FROM performance_schema.variables_info AS a, performance_schema.global_variables AS b WHERE a.variable_name = b.variable_name AND a.variable_name LIKE 'test_component.sensitive%';
--#
-- source: t/sensitive_variables_rewrite.test:11
CALL mtr.add_suppression('Persisting SENSITIVE variables in encrypted form requires keyring component loaded through manifest file.');
--#
-- source: t/sensitive_variables_rewrite.test:39
SET @@session.autocommit = 0, @@session.debug_sensitive_session_string= "haha";
--#
-- source: t/sensitive_variables_rewrite.test:52
SELECT COUNT(*) FROM mysql.general_log WHERE argument LIKE ('%haha%');
--#
-- source: t/sensitive_variables_rewrite.test:55
SELECT COUNT(*) FROM mysql.general_log WHERE argument LIKE ('%REDACTED%');
--#
-- source: t/sensitive_variables_rewrite.test:58
SELECT argument FROM mysql.general_log WHERE argument LIKE ('SET%');
--#
-- source: t/sensitive_variables_upgrade.test:22
SELECT * FROM performance_schema.persisted_variables ORDER BY variable_name ASC;
--#
-- source: t/sensitive_variables_upgrade.test:25
SELECT @@global.partial_revokes;
--#
-- source: t/sensitive_variables_upgrade.test:26
SELECT @@global.auto_increment_increment;
--#
-- source: t/sensitive_variables_upgrade.test:28
SELECT @@global.back_log;
--#
-- source: t/server_offline_1.test:7
SET @global_saved_tmp =  @@global.offline_mode;
--#
-- source: t/server_offline_2.test:8
SELECT * FROM performance_schema.global_variables WHERE variable_name LIKE '%offline_mode%';
--#
-- source: t/server_offline_3.test:8
SET @global_autocommit =  @@global.autocommit;
--#
-- source: t/server_offline_4.test:21
CREATE TABLE t2 (c1 int,c2 char(10));
--#
-- source: t/server_offline_4.test:22
INSERT INTO t2 VALUES (1,'aaaaaaaaaa');
--#
-- source: t/server_offline_4.test:23
INSERT INTO t2 VALUES (2,'bbbbbbbbbb');
--#
-- source: t/server_offline_4.test:35
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t2 add column j int";
--#
-- source: t/server_offline_4.test:47
SELECT COUNT(USER) FROM INFORMATION_SCHEMA.PROCESSLIST;
--#
-- source: t/server_offline_4.test:55
SELECT * FROM t2 ORDER BY c1;
--#
-- source: t/server_offline_7.test:22
CREATE DATABASE wl3836;
--#
-- source: t/server_offline_7.test:23
USE wl3836;
--#
-- source: t/server_offline_7.test:26
SELECT COUNT(USER) FROM INFORMATION_SCHEMA.PROCESSLIST WHERE DB LIKE 'wl3836';
--#
-- source: t/server_offline_7.test:33
GRANT ALL ON wl3836.* TO 'user1'@'localhost', 'user2'@'localhost';
--#
-- source: t/server_offline_7.test:40
CREATE TABLE t1 (id INT PRIMARY KEY AUTO_INCREMENT) ENGINE=MYISAM;
--#
-- source: t/server_offline_7.test:41
CREATE TABLE t2 (id INT UNSIGNED NOT NULL);
--#
-- source: t/server_offline_7.test:43
INSERT INTO t1 VALUES
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0);
--#
-- source: t/server_offline_7.test:49
INSERT t1 SELECT 0 FROM t1 AS a1, t1 AS a2 LIMIT 4032;
--#
-- source: t/server_offline_7.test:52
INSERT INTO t2 SELECT id FROM t1;
--#
-- source: t/server_offline_7.test:58
(SELECT DISTINCT a.id FROM t2 a, t2 b, t2 c, t2 d
     GROUP BY ACOS(1/a.id), b.id, c.id, d.id
     HAVING a.id BETWEEN 10 AND 20);
--#
-- source: t/server_offline_7.test:92
DROP DATABASE wl3836;
--#
-- source: t/server_offline_7.test:109
SET @slave_saved_tmp = @@global.offline_mode;
--#
-- source: t/server_offline_debug.test:11
SET DEBUG_SYNC='after_lock_offline_mode_acquire SIGNAL lock_offline_mode_acquired WAIT_FOR lock_thd_data_acquired';
--#
-- source: t/server_offline_debug.test:15
SET DEBUG_SYNC='now WAIT_FOR lock_offline_mode_acquired';
--#
-- source: t/server_offline_debug.test:16
SET DEBUG_SYNC='materialize_session_variable_array_THD_locked SIGNAL lock_thd_data_acquired';
--#
-- source: t/server_uuid.test:16
CALL mtr.add_suppression("Source's UUID has changed, its old UUID is");
--#
-- source: t/session_tracker.test:18
SELECT @@session.session_track_schema;
--#
-- source: t/session_tracker.test:19
SELECT @@session.session_track_system_variables;
--#
-- source: t/session_tracker.test:22
SELECT @@global.session_track_schema;
--#
-- source: t/session_tracker.test:34
SELECT @@session.character_set_client, @@session.character_set_results, @@session.character_set_connection;
--#
-- source: t/session_tracker.test:39
SET @@session.character_set_client=utf8mb3;
--#
-- source: t/session_tracker.test:41
SET @@session.character_set_results=utf8mb3;
--#
-- source: t/session_tracker.test:43
SET @@session.character_set_connection=utf8mb3;
--#
-- source: t/session_tracker.test:48
SELECT @@session.time_zone;
--#
-- source: t/session_tracker.test:50
SET @@session.time_zone='Europe/Moscow';
--#
-- source: t/session_tracker.test:53
SET @@session.time_zone='MET';
--#
-- source: t/session_tracker.test:58
SET @@session.time_zone='funny';
--#
-- source: t/session_tracker.test:71
SET @@session.autocommit= OFF;
--#
-- source: t/session_tracker.test:74
SET @@session.autocommit= ON;
--#
-- source: t/session_tracker.test:79
SET @@session.autocommit= foo;
--#
-- source: t/session_tracker.test:86
SET @@session.autocommit=OFF, @@time_zone='SYSTEM';
--#
-- source: t/session_tracker.test:92
SET @@session.autocommit=ON, @@time_zone='INVALID';
--#
-- source: t/session_tracker.test:100
SELECT @@session.sql_mode;
--#
-- source: t/session_tracker.test:103
SET @@session.session_track_system_variables='sql_mode';
--#
-- source: t/session_tracker.test:105
SET @sql_mode_saved= @@session.sql_mode;
--#
-- source: t/session_tracker.test:106
SET @@session.sql_mode='traditional';
--#
-- source: t/session_tracker.test:110
SET @@session.sql_mode='invalid';
--#
-- source: t/session_tracker.test:116
SET @@session.sql_mode= @sql_mode_saved;
--#
-- source: t/session_tracker.test:119
SET @@session.session_track_system_variables='';
--#
-- source: t/session_tracker.test:126
SET @@session.session_track_system_variables=NULL;
--#
-- source: t/session_tracker.test:133
SET @@session.session_track_system_variables='var1,NULL';
--#
-- source: t/session_tracker.test:143
SET @@session.session_track_system_variables='autocommit,time_zone,
                                              transaction_isolation';
--#
-- source: t/session_tracker.test:149
CREATE PROCEDURE my_proc() BEGIN
  SET @@session.autocommit=OFF;
  SET @@session.time_zone='-6:00';
  SET @@session.transaction_isolation='READ-COMMITTED';
END;|

DELIMITER ;|
CALL my_proc;
CALL my_proc;
DROP PROCEDURE my_proc;

--echo 
SHOW VARIABLES LIKE 'var1';
SHOW VARIABLES LIKE 'var1';
--echo 
SET @@session.session_track_system_variables='var1,sql_mode,var2';
SELECT @@session.session_track_system_variables;
--echo

SET @@session.sql_mode='ANSI';

--echo 
--echo
SELECT @@session.sql_mode;
SET @@session.sql_mode=@@session.sql_mode;

--echo 
--echo
SET @@session.session_track_system_variables='session_track_system_variables';
SELECT @@session.session_track_system_variables;

--echo
--echo 
--echo
SELECT @@session.session_track_schema;

USE mysql;
USE test;
--echo 
--error ER_BAD_DB_ERROR
USE non_existing_db;
USE mysql;
USE mysql;
USE test;

--echo 
--echo
SET @@session.session_track_schema=false;
SELECT @@session.session_track_schema;

--echo 
USE mysql;
--echo 
USE test;
--echo

--echo 
--echo
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_schema=ONN;
SELECT @@session.session_track_schema;

--echo 
USE mysql;
--echo 
USE test;
--echo

--echo 
SET @@session.session_track_schema=ON;
USE test;

--echo 
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_schema=OFFF;
USE test;

--echo 
--echo
--change_user root,,mysql

--echo 
--echo 
--echo
SET @@session.session_track_schema=OFF;
SELECT @@global.session_track_schema;
SELECT @@session.session_track_schema;
SET @@session.session_track_schema=@@global.session_track_schema;
SELECT @@session.session_track_schema;

--disable_session_track_info

--echo 
--echo 
--echo 
--echo 

call mtr.add_suppression("Dictionary file not specified");

SELECT @@global.session_track_system_variables;
SELECT @@session.session_track_system_variables;
--echo

SET @@session.session_track_system_variables='validate_password_policy,autocommit';

--echo 
--replace_regex /\.dll/.so/
eval INSTALL PLUGIN validate_password SONAME '$VALIDATE_PASSWORD';
--echo 
--echo

SELECT @@session.session_track_system_variables;
--echo 
SET @@session.session_track_system_variables='validate_password_policy,autocommit';
--echo

--echo 
UNINSTALL PLUGIN validate_password;


--echo 
--echo 
--echo 

--enable_session_track_info

--echo
--echo 
--echo 
--echo 
--echo 
--echo 

--echo 
--echo 
--echo 
--echo 

--echo 
--reset_connection

CREATE TABLE test.t(i INT);
SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
CREATE TEMPORARY TABLE test.t1(i INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;

SET @@session.session_track_state_change=OFF;
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
DROP TEMPORARY TABLE test.t1;

CREATE TEMPORARY TABLE test.t1(i INT);
SET @@session.session_track_state_change=ON;
--echo expect 1
ALTER TABLE test.t1 ADD COLUMN (j INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo expect 1
DEALLOCATE PREPARE p1;

SET @@session.session_track_state_change=OFF;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
DEALLOCATE PREPARE p1;

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
SET NAMES 'utf8mb3';

SET @@session.session_track_state_change=OFF;
--echo 
SET NAMES 'utf8mb3';

--echo 
--reset_connection

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
USE test;

SET @@session.session_track_state_change=OFF;
--echo 
USE test;

--echo 
--reset_connection

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
SET @var1=20;

SET @@session.session_track_state_change=OFF;
--echo 
SET @var1=20;

--echo 
--reset_connection

--echo
--echo 
--echo

SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
PREPARE p2 FROM 'SELECT i FROM test.t';
--echo 
DEALLOCATE PREPARE p1;
--echo expect 1
CREATE TEMPORARY TABLE test.t1(i INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;
--echo 
DEALLOCATE PREPARE p2;

SET @@session.session_track_state_change=ON;
--echo 
USE test;
--echo 
SET @var3= 10;
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
--echo 
ALTER TABLE test.t1 ADD COLUMN (j INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;
--reset_connection

--echo
--echo 
--echo

--echo 
SET @@session.session_track_state_change=OFF;
USE test;
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
PREPARE p1 FROM 'SELECT i FROM test.t';
SET @@session.session_track_state_change=ON;
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
--echo 
--echo 
DROP TEMPORARY TABLE test.t1;
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
SET @var1= 20;
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
SET autocommit= 1;
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
--echo 
DROP TEMPORARY TABLE test.t1;
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
CREATE TEMPORARY TABLE test.t1(i INT);
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
DEALLOCATE PREPARE p1;

--echo 
--reset_connection

--echo
--echo 
--echo

SET @@session.session_track_state_change=1;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
SET @@session.session_track_state_change=0;
EXECUTE p1;
SET @@session.session_track_state_change=True;
--echo 
DEALLOCATE PREPARE p1;
SET @@session.session_track_state_change=falSe;
DROP TABLE test.t;

--echo
--echo 
--echo

--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=oNN;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=FALS;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=20;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=OFFF;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=NULL;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change='';

--echo
--echo 
--echo

--echo 
SET @@session.session_track_system_variables='time_zone,transaction_isolation';
SET @@session.time_zone='-6:00';
SET @@session.session_track_state_change=1;
--echo 
SET @@session.transaction_isolation='READ-COMMITTED';
--echo 
SET @var2= 20;

--echo 
SET @@session.session_track_state_change=1;
SET @@session.session_track_schema=1;
--echo 
USE test;

--echo 
--echo 
SET @@session.time_zone='-6:00';
SET @@session.session_track_state_change=1;
--echo 
SET @var2= 20;
SET @@session.session_track_schema=1;
--echo 
USE test;

--echo 
SET @@session.session_track_state_change=1;
--echo 
SET @@session.session_track_system_variables='transaction_isolation';
--echo 
SET @@session.session_track_schema=1;
--echo 
SET @@session.session_track_state_change=1;
SET @@session.session_track_state_change=0;

--echo 

SET @@session.session_track_state_change=1;
SELECT @@session.session_track_state_change;
--reset_connection
--echo 
SELECT @@session.session_track_state_change;

--echo 

--reset_connection
SHOW VARIABLES like 'session_track_state_change';
SET @@session.session_track_state_change=1;
SHOW VARIABLES like 'session_track_state_change';
--reset_connection
SHOW VARIABLES like 'session_track_state_change';

connection default;

--echo 
--echo 
--echo 

delimiter $;
create function f() returns longtext no sql
begin
  declare continue handler for sqlexception begin end;
  replace into asd values();
  return 'a';
end $
delimiter ;$

set session_track_system_variables=f();
set session_track_system_variables=DEFAULT;

drop function f;

--echo
--echo
--#
-- source: t/session_tracker_trx_state.test:76
SET autocommit=1;
--#
-- source: t/session_tracker_trx_state.test:78
SELECT @@session.session_track_system_variables INTO @old_track_list;
--#
-- source: t/session_tracker_trx_state.test:79
SET @track_list= CONCAT(@old_track_list, ",transaction_isolation,
                                           transaction_read_only");
--#
-- source: t/session_tracker_trx_state.test:81
SET SESSION session_track_system_variables=@track_list;
--#
-- source: t/session_tracker_trx_state.test:83
SELECT @@session.session_track_state_change INTO @old_track_enable;
--#
-- source: t/session_tracker_trx_state.test:84
SET SESSION session_track_state_change=TRUE;
--#
-- source: t/session_tracker_trx_state.test:86
SELECT @@session.session_track_transaction_info INTO @old_track_tx;
--#
-- source: t/session_tracker_trx_state.test:97
SET SESSION session_track_transaction_info="STATE";
--#
-- source: t/session_tracker_trx_state.test:108
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
--#
-- source: t/session_tracker_trx_state.test:119
SET @dummy=0;
--#
-- source: t/session_tracker_trx_state.test:127
SET autocommit=0;
--#
-- source: t/session_tracker_trx_state.test:135
SELECT f1 FROM t1 LIMIT 1 INTO @dummy;
--#
-- source: t/session_tracker_trx_state.test:137
SELECT f1 FROM t1;
--#
-- source: t/session_tracker_trx_state.test:140
BEGIN WORK;
--#
-- source: t/session_tracker_trx_state.test:145
SELECT RAND(22) INTO @dummy;
--#
-- source: t/session_tracker_trx_state.test:168
CREATE TABLE t2 (f1 INT) ENGINE="InnoDB";
--#
-- source: t/session_tracker_trx_state.test:188
SET SESSION session_track_transaction_info="CHARACTERISTICS";
--#
-- source: t/session_tracker_trx_state.test:223
SET TRANSACTION   READ ONLY, ISOLATION LEVEL SERIALIZABLE;
--#
-- source: t/session_tracker_trx_state.test:233
SET SESSION transaction_read_only=0;
--#
-- source: t/session_tracker_trx_state.test:249
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
--#
-- source: t/session_tracker_trx_state.test:306
SET session_track_transaction_info="STATE";
--#
-- source: t/session_tracker_trx_state.test:324
SET session_track_transaction_info="CHARACTERISTICS";
--#
-- source: t/session_tracker_trx_state.test:366
ALTER TABLE t1 ADD COLUMN f2 INT;
--#
-- source: t/session_tracker_trx_state.test:371
INSERT INTO t1 VALUES(2,2);
--#
-- source: t/session_tracker_trx_state.test:373
ALTER TABLE t1 ADD COLUMN f3 INT;
--#
-- source: t/session_tracker_trx_state_myisam.test:92
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
--#
-- source: t/session_tracker_trx_state_myisam.test:95
SELECT 1 FROM DUAL;
--#
-- source: t/session_tracker_trx_state_myisam.test:100
SET @x=UUID();
--#
-- source: t/session_tracker_trx_state_myisam.test:102
SET @x=1;
--#
-- source: t/session_tracker_trx_state_myisam.test:123
SELECT 1 FROM DUAL INTO @x;
--#
-- source: t/session_tracker_trx_state_myisam.test:152
SELECT f1 FROM t2;
--#
-- source: t/session_tracker_trx_state_myisam.test:188
SELECT 1 FROM DUAL INTO @dummy;
--#
-- source: t/session_tracker_trx_state_myisam.test:209
COMMIT; INSERT INTO t2 VALUES (1); BEGIN; |
delimiter ;|
COMMIT;
DROP TABLE t2;
--echo 
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
BEGIN;




delimiter;
--#
-- source: t/session_tracker_trx_state_myisam.test:222
COMMIT; INSERT INTO t2 VALUES (1); BEGIN; INSERT INTO t1 VALUES (99); |
delimiter ;|
COMMIT;
DROP TABLE t1;
DROP TABLE t2;
--echo


--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
INSERT INTO t1 VALUES (1);
INSERT INTO t2 VALUES (2);
DELIMITER;
--#
-- source: t/session_tracker_trx_state_myisam.test:239
CREATE PROCEDURE proc1()
BEGIN
  SET @dummy = 0;
  IF (SELECT f1 FROM t1) THEN
    SET @dummy = 1;
  END IF;
END|
CREATE PROCEDURE proc2()
BEGIN
  CALL proc1();
  UPDATE t1 SET f1=4;
END|
CREATE PROCEDURE proc3()
BEGIN
  DECLARE x CHAR(36);
  SET x=UUID();
END|
CREATE PROCEDURE proc4(x CHAR(36))
BEGIN
END|
CREATE PROCEDURE proc5()
BEGIN
  SELECT f1 FROM t1;
  SELECT f1 FROM t2;
END|
CREATE PROCEDURE proc6a()
BEGIN
  IF (SELECT f1 FROM t1) THEN
    SET @dummy = 1;
  END IF;
  ALTER TABLE t1 ADD COLUMN f2 INT;
  IF (SELECT f1 FROM t2) THEN
    SET @dummy = 1;
  END IF;
END|
CREATE PROCEDURE proc6b()
BEGIN
  SELECT f1 FROM t1;
  ALTER TABLE t1 ADD COLUMN f3 INT;
  SELECT f1 FROM t2;
END|
CREATE PROCEDURE proc7(x INT)
BEGIN
  SELECT f1   FROM t1;
  SELECT f1*2 FROM t1;
END|
CREATE PROCEDURE proc8(x INT)
BEGIN
  SELECT f1   FROM t1;
  IF (SELECT f1 FROM t2) THEN
    SET @dummy = 1;
  END IF;
END|
CREATE PROCEDURE proc9(x INT)
BEGIN
  SELECT f1   FROM t1;
  IF (SELECT f1 FROM t1) THEN
    SET @dummy = 1;
  END IF;
END|
DELIMITER ;|
BEGIN;
--echo 
CALL proc3();
--echo 
CALL proc1();
--echo 
CALL proc2();
COMMIT;
BEGIN;
CALL proc4(UUID());
COMMIT;
--echo 
--echo 
CALL proc5();
--echo
BEGIN;
--echo 
--echo 
CALL proc5();
COMMIT;
SET autocommit=0;
--echo 
--echo 
CALL proc5();
COMMIT;
--echo
BEGIN;
--echo 
--echo 
CALL proc5();
COMMIT;
--echo
--echo 
BEGIN;
--echo 
--echo 
CALL proc6b();
COMMIT;
BEGIN;
--echo 
--echo 
CALL proc6a();
COMMIT;
--echo
--echo 
BEGIN;

SELECT 1 FROM DUAL;
CALL proc7((SELECT f1 FROM t2));
COMMIT;
SET autocommit=1;
--echo 
BEGIN;

SELECT 1 FROM DUAL;
CALL proc7((SELECT f1 FROM t2));
COMMIT;
--echo 
CALL proc8((SELECT f1 FROM t2));
--echo
BEGIN;
--echo 
CALL proc8((SELECT f1 FROM t2));
COMMIT;
--echo
BEGIN;
--echo 
CALL proc9((SELECT f1 FROM t2));
COMMIT;
--echo
DROP PROCEDURE proc1;
DROP PROCEDURE proc2;
DROP PROCEDURE proc3;
DROP PROCEDURE proc4;
DROP PROCEDURE proc5;
DROP PROCEDURE proc6a;
DROP PROCEDURE proc6b;
DROP PROCEDURE proc7;
DROP PROCEDURE proc8;
DROP PROCEDURE proc9;
DROP TABLE t1;
DROP TABLE t2;
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
BEGIN;
	




SELECT CONVERT_TZ('2004-01-01 12:00:00','GMT','MET');
COMMIT;
DROP TABLE t2;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
SET autocommit=0;
SELECT 1  FROM DUAL;
SELECT f1 FROM t1;
--echo 
UNLOCK TABLES;
--echo 
LOCK TABLES t1 WRITE;
INSERT INTO t1 VALUES (1);
INSERT INTO t1 VALUES (2);
SELECT f1 FROM t1;
COMMIT;
SET TRANSACTION READ ONLY;
SET TRANSACTION READ WRITE;
UNLOCK TABLES;
--echo
SET autocommit=1;
LOCK TABLE t1 WRITE, t2 WRITE;
INSERT INTO t2 VALUES (3);
INSERT INTO t1 VALUES (3);
SELECT f1 FROM t1 WHERE f1 > 2;
UNLOCK TABLES;
--echo 
SET SESSION session_track_transaction_info="CHARACTERISTICS";
LOCK TABLE t1 WRITE;
INSERT INTO t1 VALUES (3);
SELECT f1 FROM t1 WHERE f1 > 2;
UNLOCK TABLES;
SET session_track_transaction_info="STATE";
DROP TABLE t1;
DROP TABLE t2;

--echo 
--echo 
--echo 
--echo 

--disable_session_track_info

SET SESSION session_track_system_variables= @old_track_list;
SET SESSION session_track_state_change=@old_track_enable;
SET SESSION session_track_transaction_info=@old_track_tx;
--#
-- source: t/shm.test:30
SET @max_allowed_packet= @@global.max_allowed_packet;
--#
-- source: t/shm.test:31
SET @net_buffer_length= @@global.net_buffer_length;
--#
-- source: t/shm_server_restart.test:30
SELECT 100;
--#
-- source: t/show_check_cs.test:29
drop table if exists t1aa,t2aa;
--#
-- source: t/show_check_cs.test:33
delete from mysql.user where user='mysqltest_1' || user='mysqltest_2' || user='mysqltest_3';
--#
-- source: t/show_check_cs.test:34
delete from mysql.db where user='mysqltest_1' || user='mysqltest_2' || user='mysqltest_3';
--#
-- source: t/show_check_cs.test:39
create table t1 (a int not null primary key, b int not null,c int not null, key(b,c));
--#
-- source: t/show_check_cs.test:40
insert into t1 values (1,2,2),(2,2,3),(3,2,4),(4,2,4);
--#
-- source: t/show_check_cs.test:47
check table t1 fast;
--#
-- source: t/show_check_cs.test:49
check table t1 changed;
--#
-- source: t/show_check_cs.test:50
insert into t1 values (5,5,5);
--#
-- source: t/show_check_cs.test:52
check table t1 medium;
--#
-- source: t/show_check_cs.test:79
show variables like "wait_timeout%";
--#
-- source: t/show_check_cs.test:80
show variables like "WAIT_timeout%";
--#
-- source: t/show_check_cs.test:81
show variables like "this_doesn't_exists%";
--#
-- source: t/show_check_cs.test:84
show table status from test like "this_doesn't_exists%";
--#
-- source: t/show_check_cs.test:90
show databases like "test%";
--#
-- source: t/show_check_cs.test:103
create table t1 (
  test_set set( 'val1', 'val2', 'val3' ) not null default '',
  name char(20) default 'O''Brien' comment 'O''Brien as default',
  c int not null comment 'int column',
  `c-b` int comment 'name with a minus',
  `space 2` int comment 'name with a space'
  ) comment = 'it\'s a table' ;
--#
-- source: t/show_check_cs.test:114
show full columns from t1;
--#
-- source: t/show_check_cs.test:117
create table t1 (a int not null, unique aa (a));
--#
-- source: t/show_check_cs.test:120
create table t1 (a int not null, primary key (a));
--#
-- source: t/show_check_cs.test:138
create table t1 (a decimal(9,2), b decimal (9,0), e double(9,2), f double(5,0), h float(3,2), i float(3,0));
--#
-- source: t/show_check_cs.test:147
create table t2 select max(a) from t1;
--#
-- source: t/show_check_cs.test:153
create table t1 (c decimal, d double, f float, r real);
--#
-- source: t/show_check_cs.test:157
create table t1 (c decimal(3,3), d double(3,3), f float(3,3));
--#
-- source: t/show_check_cs.test:165
SET @old_sql_mode= @@sql_mode, sql_mode= '';
--#
-- source: t/show_check_cs.test:166
SET @old_sql_quote_show_create= @@sql_quote_show_create, sql_quote_show_create= OFF;
--#
-- source: t/show_check_cs.test:168
CREATE TABLE ```ab``cd``` (i INT);
--#
-- source: t/show_check_cs.test:169
SHOW CREATE TABLE ```ab``cd```;
--#
-- source: t/show_check_cs.test:170
DROP TABLE ```ab``cd```;
--#
-- source: t/show_check_cs.test:172
CREATE TABLE ```ab````cd``` (i INT);
--#
-- source: t/show_check_cs.test:173
SHOW CREATE TABLE ```ab````cd```;
--#
-- source: t/show_check_cs.test:174
DROP TABLE ```ab````cd```;
--#
-- source: t/show_check_cs.test:176
CREATE TABLE ```a` (i INT);
--#
-- source: t/show_check_cs.test:177
SHOW CREATE TABLE ```a`;
--#
-- source: t/show_check_cs.test:178
DROP TABLE ```a`;
--#
-- source: t/show_check_cs.test:180
CREATE TABLE `a.1` (i INT);
--#
-- source: t/show_check_cs.test:181
SHOW CREATE TABLE `a.1`;
--#
-- source: t/show_check_cs.test:182
DROP TABLE `a.1`;
--#
-- source: t/show_check_cs.test:184
SET sql_mode= 'ANSI_QUOTES';
--#
-- source: t/show_check_cs.test:186
CREATE TABLE """a" (i INT);
--#
-- source: t/show_check_cs.test:187
SHOW CREATE TABLE """a";
--#
-- source: t/show_check_cs.test:188
DROP TABLE """a";
--#
-- source: t/show_check_cs.test:193
SET sql_quote_show_create= OFF;
--#
-- source: t/show_check_cs.test:199
CREATE TABLE `table` (i INT);
--#
-- source: t/show_check_cs.test:200
SHOW CREATE TABLE `table`;
--#
-- source: t/show_check_cs.test:201
DROP TABLE `table`;
--#
-- source: t/show_check_cs.test:203
SET sql_quote_show_create= @old_sql_quote_show_create;
--#
-- source: t/show_check_cs.test:204
SET sql_mode= @old_sql_mode;
--#
-- source: t/show_check_cs.test:210
select @@max_heap_table_size;
--#
-- source: t/show_check_cs.test:212
CREATE TABLE t1 (
 a int(11) default NULL,
 KEY a USING BTREE (a)
) ENGINE=HEAP;
--#
-- source: t/show_check_cs.test:217
CREATE TABLE t2 (
 b int(11) default NULL,
 index(b)
) ENGINE=HEAP;
--#
-- source: t/show_check_cs.test:222
CREATE TABLE t3 (
 a int(11) default NULL,
 b int(11) default NULL,
 KEY a USING BTREE (a),
 index(b)
) ENGINE=HEAP;
--#
-- source: t/show_check_cs.test:231
insert into t3 values (1,1),(2,2);
--#
-- source: t/show_check_cs.test:232
analyze table t1, t2, t3;
--#
-- source: t/show_check_cs.test:235
insert into t1 values (3),(4);
--#
-- source: t/show_check_cs.test:236
insert into t2 values (3),(4);
--#
-- source: t/show_check_cs.test:237
insert into t3 values (3,3),(4,4);
--#
-- source: t/show_check_cs.test:242
insert into t2 values (5);
