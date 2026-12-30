#! /bin/bash

for dir in private share train
do
  rm -rf $dir
  mkdir $dir
  cd $dir
    xxpaper make cards ../../1828-Papers,XXP_assets_44x64 -f $dir
    if [ "$dir" == "share" ] 
    then
      rm *share_[3-9].pdf
      for file in *share_2.pdf
      do
        mv $file ${file/share_2.pdf/share_\[face,8\]}.pdf
      done
    fi
    for file in *.pdf
    do
      pdftoppm -singlefile -scale-to-x 599 -scale-to-y 825 -png ${file} ${file/.pdf}
    done
    rm *.pdf
  cd ..
done
