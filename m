Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197400;
	b=fd+fFqyCZkXFswFU8RTagcqms8IMynh/GHYIfXN9P6H9HTYN8XxQbkMK9wl7t+rzDz3N
	 t2qMAEaHeNYnASI4KKUfKMbDm8ndwAa1BI7JX/yNwiIAHsYBtI3F+w4KeDyEsBIsTTbot
	 jMQGcKccr/AMGgGljNPjPPoNyOemtre5aRYOC/cpMuob5sviMRgJFYw8nlukG+Vx+ePCV
	 qUvam96EYmLj/OALerWaCZjbVa8/meR9OpjxOeTF9aPU9+9P0V0tOx8qo3Zjhx4YpDefm
	 O2QrBK5xRV6tM2drK0KYe08zNp4KWfDdPJuMdUc7CFC3hRCfN+wwo1rLuVu0MFWpeRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Csi+zPFOMnA4Bpty/1cKNs7FfN2m9HzaNGY4EStSZns=;
	b=IOMThszbrTlKJFKd4KJTFm3XIrrLh1UgSKxsFRGJbY1FhrL5YSAShwZSpwRCybePpZSP
	 pL2EKIuFiYUL+v8zQ2pZXSaT4yjSh5j3lw4s2SZemz+xO28llIoR9g+VfpzeyWj6MP3fy
	 X91u2s1Aotu5s9nK2WvCXHTi1qXU6BH/rY8dtla16866x3LU+CJWLh/ZnUhPV+z0/eCuW
	 2lnOnizHLq7CDsq2ax2R1uw6hbaBl5JW3jhop5sK/j9UPJATJn1dSlMU7uZZuk55V+T+E
	 ZjAUE7iZb5W/bQle6Qvfz5yT1NFs/eJxdKKF3b+t6EJs2P6jzW4I/m86La3ONDnMi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esy1xS6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC43160A260A;
	Sun, 13 Dec 2026 21:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esy1xS6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA7B1F01563;
	Sun, 13 Dec 2026 21:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197400;
	bh=Csi+zPFOMnA4Bpty/1cKNs7FfN2m9HzaNGY4EStSZns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=esy1xS6PjdPH+U+6gdzkuCBuTw2qWDQSUIybCTuhh3EIW2z/mnlSmCoFP/VMzsDOp
	 dvBO9Hae/U9riEbhk/k4hxTJmIv9bp/5J+Icv7FENo0hxC10B+cowCYduYdE/BIboY
	 JzZVavYk0vUX6Y3lWXytjnwETRQ4VEuBpkFPIxCnPzi76goR/O5MZC67enOpqFbmdw
	 C3/ZKnI+N+D6Civhuk2U1JrBIXDnqf4I+Ddl20uKPXs/7y/YpzBF9ylnRIZSZAmgha
	 50s0Z4k9XJ/rFors0A8bTqzuVanoU1VRLC/28f6TgygYCkl5xbaFkVDTHTHR2+pSDw
	 quNQIi+yLzmsA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 2/8] tests: rename OVL_BASE_* to generic BASE_* in tests
Date: Mon, 14 Dec 2026 05:29:36 +0800
Message-ID: <20261213212955.3854161-2-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214052942.3854084-1-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214052942.3854084-1-zlang@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Mechanical rename all OVL_BASE_* variable references to BASE_* in
tests/overlay/ and tests/generic/009. No functional changes.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 tests/generic/009 |  4 ++--
 tests/overlay/001 |  4 ++--
 tests/overlay/002 |  2 +-
 tests/overlay/003 |  2 +-
 tests/overlay/004 |  4 ++--
 tests/overlay/005 | 30 +++++++++++++++---------------
 tests/overlay/006 |  8 ++++----
 tests/overlay/008 |  4 ++--
 tests/overlay/009 |  2 +-
 tests/overlay/010 |  8 ++++----
 tests/overlay/011 |  4 ++--
 tests/overlay/012 |  4 ++--
 tests/overlay/013 |  2 +-
 tests/overlay/014 | 10 +++++-----
 tests/overlay/015 |  2 +-
 tests/overlay/016 |  2 +-
 tests/overlay/017 |  2 +-
 tests/overlay/018 |  2 +-
 tests/overlay/019 |  2 +-
 tests/overlay/020 |  2 +-
 tests/overlay/021 |  6 +++---
 tests/overlay/022 |  2 +-
 tests/overlay/023 |  2 +-
 tests/overlay/024 |  2 +-
 tests/overlay/027 |  2 +-
 tests/overlay/028 |  2 +-
 tests/overlay/029 |  4 ++--
 tests/overlay/030 |  2 +-
 tests/overlay/031 | 10 +++++-----
 tests/overlay/032 |  6 +++---
 tests/overlay/033 |  4 ++--
 tests/overlay/034 |  4 ++--
 tests/overlay/035 |  8 ++++----
 tests/overlay/036 | 12 ++++++------
 tests/overlay/037 | 10 +++++-----
 tests/overlay/038 | 12 ++++++------
 tests/overlay/039 |  4 ++--
 tests/overlay/040 |  4 ++--
 tests/overlay/041 | 10 +++++-----
 tests/overlay/042 |  2 +-
 tests/overlay/043 |  6 +++---
 tests/overlay/044 |  6 +++---
 tests/overlay/045 |  8 ++++----
 tests/overlay/046 |  8 ++++----
 tests/overlay/047 |  2 +-
 tests/overlay/048 |  6 +++---
 tests/overlay/049 |  4 ++--
 tests/overlay/050 |  6 +++---
 tests/overlay/051 |  8 ++++----
 tests/overlay/052 |  8 ++++----
 tests/overlay/053 |  8 ++++----
 tests/overlay/054 |  6 +++---
 tests/overlay/055 |  8 ++++----
 tests/overlay/056 |  8 ++++----
 tests/overlay/057 | 10 +++++-----
 tests/overlay/058 |  6 +++---
 tests/overlay/059 |  4 ++--
 tests/overlay/060 | 10 +++++-----
 tests/overlay/061 |  2 +-
 tests/overlay/062 |  4 ++--
 tests/overlay/063 |  4 ++--
 tests/overlay/064 |  2 +-
 tests/overlay/065 |  2 +-
 tests/overlay/066 |  6 +++---
 tests/overlay/067 |  8 ++++----
 tests/overlay/068 | 10 +++++-----
 tests/overlay/069 | 12 ++++++------
 tests/overlay/070 | 12 ++++++------
 tests/overlay/071 | 12 ++++++------
 tests/overlay/072 |  2 +-
 tests/overlay/073 |  6 +++---
 tests/overlay/075 |  4 ++--
 tests/overlay/076 |  6 +++---
 tests/overlay/077 |  4 ++--
 tests/overlay/078 |  6 +++---
 tests/overlay/079 | 12 ++++++------
 tests/overlay/080 | 10 +++++-----
 tests/overlay/081 |  6 +++---
 tests/overlay/082 |  4 ++--
 tests/overlay/083 | 16 ++++++++--------
 tests/overlay/084 | 14 +++++++-------
 tests/overlay/085 | 12 ++++++------
 tests/overlay/086 | 12 ++++++------
 tests/overlay/087 |  4 ++--
 tests/overlay/088 | 12 ++++++------
 tests/overlay/089 | 10 +++++-----
 tests/overlay/090 | 14 +++++++-------
 tests/overlay/091 |  6 +++---
 88 files changed, 282 insertions(+), 282 deletions(-)

diff --git a/tests/generic/009 b/tests/generic/009
index 05c5e408..5eb1540a 100755
--- a/tests/generic/009
+++ b/tests/generic/009
@@ -24,8 +24,8 @@ testfile=$TEST_DIR/009.$$
 if [ "$FSTYP" = "ext4" ]; then
 	_ext4_disable_extent_zeroout
 fi
-if [ "$FSTYP" = "overlay" -a "$OVL_BASE_FSTYP" = "ext4" ]; then
-	_ext4_disable_extent_zeroout "$OVL_BASE_TEST_DEV"
+if [ "$FSTYP" = "overlay" -a "$BASE_FSTYP" = "ext4" ]; then
+	_ext4_disable_extent_zeroout "$BASE_TEST_DEV"
 fi
 
 # Standard zero range tests
diff --git a/tests/overlay/001 b/tests/overlay/001
index 00462f05..3c0754d5 100755
--- a/tests/overlay/001
+++ b/tests/overlay/001
@@ -22,10 +22,10 @@ _scratch_mkfs
 
 # overlay copy_up doesn't deal with sparse file well, holes will be filled by
 # zeros, so at least (4G + 4G + 8k) free space is needed on scratch base fs
-_require_fs_space $OVL_BASE_SCRATCH_MNT $((4*1024*1024*2 + 8))
+_require_fs_space $BASE_SCRATCH_MNT $((4*1024*1024*2 + 8))
 
 # Create test files with different sizes in lower dir
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/zero_size
 $XFS_IO_PROG -fc "pwrite 0 4k" $lowerdir/less_than_4g >>$seqres.full
diff --git a/tests/overlay/002 b/tests/overlay/002
index 6d9be852..640e3fa9 100755
--- a/tests/overlay/002
+++ b/tests/overlay/002
@@ -23,7 +23,7 @@ _require_scratch
 _scratch_mkfs
 
 # Create our test file.
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/foobar
 
diff --git a/tests/overlay/003 b/tests/overlay/003
index 41ad99e7..7b63e500 100755
--- a/tests/overlay/003
+++ b/tests/overlay/003
@@ -26,7 +26,7 @@ _require_scratch
 _scratch_mkfs
 
 # Create test files dirs in lower dir
-lowerdir=${OVL_BASE_SCRATCH_MNT}/${OVL_LOWER}
+lowerdir=${BASE_SCRATCH_MNT}/${OVL_LOWER}
 mkdir -p $lowerdir
 
 touch ${lowerdir}/test_file
diff --git a/tests/overlay/004 b/tests/overlay/004
index bea4bb54..3e599142 100755
--- a/tests/overlay/004
+++ b/tests/overlay/004
@@ -20,8 +20,8 @@ _require_user
 _scratch_mkfs
 
 # Create test file in lower dir
-lowerdir=${OVL_BASE_SCRATCH_MNT}/${OVL_LOWER}
-upperdir=${OVL_BASE_SCRATCH_MNT}/${OVL_UPPER}
+lowerdir=${BASE_SCRATCH_MNT}/${OVL_LOWER}
+upperdir=${BASE_SCRATCH_MNT}/${OVL_UPPER}
 mkdir -p $lowerdir
 touch ${lowerdir}/attr_file1
 chmod 000 ${lowerdir}/attr_file1
diff --git a/tests/overlay/005 b/tests/overlay/005
index 809154d9..4a246dd1 100755
--- a/tests/overlay/005
+++ b/tests/overlay/005
@@ -31,37 +31,37 @@ _cleanup()
 # them explicity after test.
 _require_scratch_nocheck
 _require_loop
-[ "$OVL_BASE_FSTYP" = "xfs" ] || _notrun "The underlying fs should be xfs"
+[ "$BASE_FSTYP" = "xfs" ] || _notrun "The underlying fs should be xfs"
 
 # Remove all files from previous tests
 _scratch_mkfs
 
 # setup loop images fs for overlayfs
-lower_img=${OVL_BASE_SCRATCH_MNT}/${seq}.$$.img
+lower_img=${BASE_SCRATCH_MNT}/${seq}.$$.img
 $XFS_IO_PROG -f -c "truncate 120m" $lower_img >>$seqres.full 2>&1
 fs_loop_dev=`_create_loop_device $lower_img`
 $MKFS_XFS_PROG -f -n ftype=1 $fs_loop_dev >>$seqres.full 2>&1
 
 # only 20m for upper dir
-upper_img=${OVL_BASE_SCRATCH_MNT}/$$.${seq}.img
+upper_img=${BASE_SCRATCH_MNT}/$$.${seq}.img
 $XFS_IO_PROG -f -c "truncate 20m" $upper_img >>$seqres.full 2>&1
 upper_loop_dev=`_create_loop_device $upper_img`
 $MKFS_XFS_PROG -f -n ftype=1 $upper_loop_dev >>$seqres.full 2>&1
 
 # mount underlying xfs
-mkdir -p ${OVL_BASE_SCRATCH_MNT}/lowermnt
-mkdir -p ${OVL_BASE_SCRATCH_MNT}/uppermnt
-_mount $fs_loop_dev ${OVL_BASE_SCRATCH_MNT}/lowermnt
-_mount $upper_loop_dev ${OVL_BASE_SCRATCH_MNT}/uppermnt
+mkdir -p ${BASE_SCRATCH_MNT}/lowermnt
+mkdir -p ${BASE_SCRATCH_MNT}/uppermnt
+_mount $fs_loop_dev ${BASE_SCRATCH_MNT}/lowermnt
+_mount $upper_loop_dev ${BASE_SCRATCH_MNT}/uppermnt
 
 # prepare dirs
-mkdir -p ${OVL_BASE_SCRATCH_MNT}/lowermnt/lower
-mkdir -p ${OVL_BASE_SCRATCH_MNT}/uppermnt/upper
-mkdir -p ${OVL_BASE_SCRATCH_MNT}/uppermnt/work
+mkdir -p ${BASE_SCRATCH_MNT}/lowermnt/lower
+mkdir -p ${BASE_SCRATCH_MNT}/uppermnt/upper
+mkdir -p ${BASE_SCRATCH_MNT}/uppermnt/work
 
-lowerd=${OVL_BASE_SCRATCH_MNT}/lowermnt/lower
-upperd=${OVL_BASE_SCRATCH_MNT}/uppermnt/upper
-workd=${OVL_BASE_SCRATCH_MNT}/uppermnt/work
+lowerd=${BASE_SCRATCH_MNT}/lowermnt/lower
+upperd=${BASE_SCRATCH_MNT}/uppermnt/upper
+workd=${BASE_SCRATCH_MNT}/uppermnt/work
 
 # Create test file in lower dir, with too big a size for
 # upper dir to copy up.
@@ -82,8 +82,8 @@ $UMOUNT_PROG $SCRATCH_MNT
 _overlay_check_scratch_dirs $lowerd $upperd $workd
 
 # unmount undelying xfs, this tiggers panic if memleak happens
-$UMOUNT_PROG ${OVL_BASE_SCRATCH_MNT}/uppermnt
-$UMOUNT_PROG ${OVL_BASE_SCRATCH_MNT}/lowermnt
+$UMOUNT_PROG ${BASE_SCRATCH_MNT}/uppermnt
+$UMOUNT_PROG ${BASE_SCRATCH_MNT}/lowermnt
 
 # success, all done
 echo "Silence is golden"
diff --git a/tests/overlay/006 b/tests/overlay/006
index 0903f76b..d3f982c4 100755
--- a/tests/overlay/006
+++ b/tests/overlay/006
@@ -24,10 +24,10 @@ echo "Silence is golden"
 _scratch_mkfs
 
 # Create test file/dir before mount
-mkdir -p $OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-mkdir -p $OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-touch $OVL_BASE_SCRATCH_MNT/$OVL_LOWER/lowertestfile
-mkdir $OVL_BASE_SCRATCH_MNT/$OVL_UPPER/uppertestdir
+mkdir -p $BASE_SCRATCH_MNT/$OVL_LOWER
+mkdir -p $BASE_SCRATCH_MNT/$OVL_UPPER
+touch $BASE_SCRATCH_MNT/$OVL_LOWER/lowertestfile
+mkdir $BASE_SCRATCH_MNT/$OVL_UPPER/uppertestdir
 
 _scratch_mount
 
diff --git a/tests/overlay/008 b/tests/overlay/008
index 8570360a..7595b686 100755
--- a/tests/overlay/008
+++ b/tests/overlay/008
@@ -23,13 +23,13 @@ _require_user
 _scratch_mkfs
 
 # Create test file on lower dir, and chown to fsgqa user
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/testfile
 chown fsgqa:fsgqa $lowerdir/testfile
 
 # chown upperdir to fsgqa user, so new file/dir can be created by the user
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $upperdir
 chown fsgqa:fsgqa $upperdir
 
diff --git a/tests/overlay/009 b/tests/overlay/009
index 8e585d27..aa239d5a 100755
--- a/tests/overlay/009
+++ b/tests/overlay/009
@@ -24,7 +24,7 @@ _require_scratch
 _scratch_mkfs
 
 # Create test file in lowerdir
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/testfile
 
diff --git a/tests/overlay/010 b/tests/overlay/010
index ecdf9e23..d77f3af7 100755
--- a/tests/overlay/010
+++ b/tests/overlay/010
@@ -27,10 +27,10 @@ _scratch_mkfs
 
 # Need two lower dirs in this test, and we mount overlay ourselves,
 # create upper and workdir as well
-lowerdir1=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER.1
-lowerdir2=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER.2
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir1=$BASE_SCRATCH_MNT/$OVL_LOWER.1
+lowerdir2=$BASE_SCRATCH_MNT/$OVL_LOWER.2
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 mkdir -p $lowerdir1 $lowerdir2 $upperdir $workdir
 
 # One lowerdir contains test dir and test files, the other contains whiteout
diff --git a/tests/overlay/011 b/tests/overlay/011
index a05568f8..27cdc239 100755
--- a/tests/overlay/011
+++ b/tests/overlay/011
@@ -25,8 +25,8 @@ _require_attrs trusted
 _scratch_mkfs
 
 # Create test dir on upper and make it opaque by setting proper xattr
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $lowerdir/testdir
 mkdir -p $upperdir/testdir
 $SETFATTR_PROG -n "trusted.overlay.opaque" -v "y" $upperdir/testdir
diff --git a/tests/overlay/012 b/tests/overlay/012
index ac25d7ca..b1c8607f 100755
--- a/tests/overlay/012
+++ b/tests/overlay/012
@@ -22,8 +22,8 @@ _require_scratch
 # remove all files from previous runs
 _scratch_mkfs
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $lowerdir/test
 
 _scratch_mount
diff --git a/tests/overlay/013 b/tests/overlay/013
index bc65076c..df9dda61 100755
--- a/tests/overlay/013
+++ b/tests/overlay/013
@@ -22,7 +22,7 @@ _require_test_program "t_dir_type"
 
 _scratch_mkfs >>$seqres.full 2>&1
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/foo $lowerdir/bar
 
diff --git a/tests/overlay/014 b/tests/overlay/014
index f07fc685..be020312 100755
--- a/tests/overlay/014
+++ b/tests/overlay/014
@@ -29,14 +29,14 @@ _require_scratch_nocheck
 _scratch_mkfs
 
 # Create multiple lowerdirs and upperdir, workdir, and testdir on lowerdir
-lowerdir1=$OVL_BASE_SCRATCH_MNT/lower1
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir1=$BASE_SCRATCH_MNT/lower1
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
 # When overlay inode index feature is enabled, a workdir cannot be reused
 # with a different upperdir. workdir2 in this test is used as the workdir
 # when lowerdir2 is used as the upperdir.
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+workdir2=$BASE_SCRATCH_MNT/workdir2
 mkdir -p $lowerdir1 $lowerdir2 $upperdir $workdir $workdir2
 mkdir -p $lowerdir1/testdir/d
 
diff --git a/tests/overlay/015 b/tests/overlay/015
index e249ab24..6dece0f2 100755
--- a/tests/overlay/015
+++ b/tests/overlay/015
@@ -23,7 +23,7 @@ _scratch_mkfs
 umask 022
 
 # Create test dir in lower dir and set sgid bit
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir/dir
 chown $qa_user:$qa_group $lowerdir/dir
 chmod 2775 $lowerdir/dir
diff --git a/tests/overlay/016 b/tests/overlay/016
index 26ce6fba..128c87d4 100755
--- a/tests/overlay/016
+++ b/tests/overlay/016
@@ -25,7 +25,7 @@ _require_xfs_io_command "open"
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create our test files.
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 echo "This is old news" > $lowerdir/foo
 
diff --git a/tests/overlay/017 b/tests/overlay/017
index 06a93fed..cc873ca7 100755
--- a/tests/overlay/017
+++ b/tests/overlay/017
@@ -32,7 +32,7 @@ _require_scratch_feature redirect_dir
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create our test files.
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 mkdir $lowerdir/dir
 touch $lowerdir/file
diff --git a/tests/overlay/018 b/tests/overlay/018
index 648f8ce9..9416c3c5 100755
--- a/tests/overlay/018
+++ b/tests/overlay/018
@@ -26,7 +26,7 @@ _require_test_program "t_dir_type"
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create 2 hardlinked files in lower
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 echo "zero" >> $lowerdir/foo
 ln $lowerdir/foo $lowerdir/bar
diff --git a/tests/overlay/019 b/tests/overlay/019
index b20b7ae5..e100a751 100755
--- a/tests/overlay/019
+++ b/tests/overlay/019
@@ -33,7 +33,7 @@ _require_scratch_nocheck
 # Remove all files from previous tests
 _scratch_mkfs
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 
 _scratch_mount
diff --git a/tests/overlay/020 b/tests/overlay/020
index 7856bc97..29ba955f 100755
--- a/tests/overlay/020
+++ b/tests/overlay/020
@@ -25,7 +25,7 @@ _require_unshare
 # Remove all files from previous tests
 _scratch_mkfs
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir/dir
 
 _scratch_mount
diff --git a/tests/overlay/021 b/tests/overlay/021
index ee5a5100..2849c80f 100755
--- a/tests/overlay/021
+++ b/tests/overlay/021
@@ -19,13 +19,13 @@ _scratch_mkfs
 
 # overlay copy_up doesn't deal with sparse file well, holes will be filled by
 # zeros, so for the worst case of hitting all the copy up bomb files, we need
-# (64*(16+32+64+128)M) free space on $OVL_BASE_SCRATCH_MNT.
+# (64*(16+32+64+128)M) free space on $BASE_SCRATCH_MNT.
 # However, triggering more than a total of 16 copy up bombs would require
 # really fast data copy (clone up doesn't take up space at all), so let's be
 # conservative and reserve space for 16 data copy ups per directory.
-_require_fs_space $OVL_BASE_SCRATCH_MNT $((16*(16+32+64+128)*1024))
+_require_fs_space $BASE_SCRATCH_MNT $((16*(16+32+64+128)*1024))
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 
 testdir=arena
diff --git a/tests/overlay/022 b/tests/overlay/022
index d33bd297..b07e4071 100755
--- a/tests/overlay/022
+++ b/tests/overlay/022
@@ -34,7 +34,7 @@ _require_scratch
 # Remove all files from previous tests
 _scratch_mkfs
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $upperdir/upper
 mkdir -p $upperdir/work
 # mount overlay with dirs in upper
diff --git a/tests/overlay/023 b/tests/overlay/023
index 43ed2551..8d9cd43b 100755
--- a/tests/overlay/023
+++ b/tests/overlay/023
@@ -29,7 +29,7 @@ _require_scratch
 _scratch_mkfs
 
 # setting acls before mount
-wkdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+wkdir=$BASE_SCRATCH_MNT/$OVL_WORK
 mkdir -p $wkdir
 setfacl -d -m o::rwx $wkdir
 
diff --git a/tests/overlay/024 b/tests/overlay/024
index 9f3a12f4..bf2139d1 100755
--- a/tests/overlay/024
+++ b/tests/overlay/024
@@ -27,7 +27,7 @@ _require_scratch
 _scratch_mkfs
 
 # making workdir
-wkdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+wkdir=$BASE_SCRATCH_MNT/$OVL_WORK
 mkdir -p $wkdir/work/foo
 
 _scratch_mount
diff --git a/tests/overlay/027 b/tests/overlay/027
index cc9e6789..923d334b 100755
--- a/tests/overlay/027
+++ b/tests/overlay/027
@@ -36,7 +36,7 @@ _require_chattr i
 _scratch_mkfs
 
 # Preparing immutable file
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $upperdir
 touch $upperdir/foo
 $CHATTR_PROG +i $upperdir/foo
diff --git a/tests/overlay/028 b/tests/overlay/028
index 26e9433f..df9e00c6 100755
--- a/tests/overlay/028
+++ b/tests/overlay/028
@@ -27,7 +27,7 @@ _require_command "$FLOCK_PROG" flock
 # Remove all files from previous tests
 _scratch_mkfs
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/foo
 
diff --git a/tests/overlay/029 b/tests/overlay/029
index 4bade9a0..219853ea 100755
--- a/tests/overlay/029
+++ b/tests/overlay/029
@@ -40,8 +40,8 @@ _require_scratch
 _scratch_mkfs
 
 # Preparing files
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $upperdir/up
 echo foo > $upperdir/up/foo
 mkdir -p $lowerdir/low
diff --git a/tests/overlay/030 b/tests/overlay/030
index af3012e7..36b2949b 100755
--- a/tests/overlay/030
+++ b/tests/overlay/030
@@ -18,7 +18,7 @@
 _begin_fstest auto quick perms
 
 timmutable=$here/src/t_immutable
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 
 # Override the default cleanup function.
 _cleanup()
diff --git a/tests/overlay/031 b/tests/overlay/031
index dd9dfcdb..7f62d5e6 100755
--- a/tests/overlay/031
+++ b/tests/overlay/031
@@ -40,14 +40,14 @@ _require_scratch_nocheck
 _scratch_mkfs
 
 # create test directorys and whiteout
-lowerdir1=$OVL_BASE_SCRATCH_MNT/lower1
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir1=$BASE_SCRATCH_MNT/lower1
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
 # When overlay inode index feature is enabled, a workdir cannot be reused
 # with a different upperdir. workdir1 in this test is used as the workdir
 # when lowerdir1 is used as the upperdir.
-workdir1=$OVL_BASE_SCRATCH_MNT/workdir1
+workdir1=$BASE_SCRATCH_MNT/workdir1
 testfile1=a
 testfile2=b
 mkdir -p $lowerdir1 $lowerdir2 $upperdir $workdir $workdir1
diff --git a/tests/overlay/032 b/tests/overlay/032
index 6103f5ef..53aa5457 100755
--- a/tests/overlay/032
+++ b/tests/overlay/032
@@ -26,13 +26,13 @@ _scratch_mkfs
 
 # overlay copy_up doesn't deal with sparse file well, holes will be filled by
 # zeros, so if both hardlinks are broken on copy up, we need (2*1G) free space
-# on $OVL_BASE_SCRATCH_MNT.
-_require_fs_space $OVL_BASE_SCRATCH_MNT $((1024*1024*2))
+# on $BASE_SCRATCH_MNT.
+_require_fs_space $BASE_SCRATCH_MNT $((1024*1024*2))
 
 # Create a large file in lower with 2 hardlinks.
 # Make the file have non zero blocks, so copy up won't be able to do
 # a naive sparse file copy up optimization.
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 $XFS_IO_PROG -fc "pwrite 1g 4k" $lowerdir/zero >> $seqres.full
 ln $lowerdir/zero $lowerdir/one
diff --git a/tests/overlay/033 b/tests/overlay/033
index 0a634560..54604a42 100755
--- a/tests/overlay/033
+++ b/tests/overlay/033
@@ -93,8 +93,8 @@ test_hardlinks()
 	find $workdir/index -mindepth 1 -type c -o -print
 }
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Remove all files from previous tests
 _scratch_mkfs
diff --git a/tests/overlay/034 b/tests/overlay/034
index ec3a0953..7bd7ea6c 100755
--- a/tests/overlay/034
+++ b/tests/overlay/034
@@ -33,8 +33,8 @@ _require_scratch
 # Without overlay index feature hardlinks are broken on copy up
 _require_scratch_feature index
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Remove all files from previous tests
 _scratch_mkfs
diff --git a/tests/overlay/035 b/tests/overlay/035
index 2a4df99a..1e3063e0 100755
--- a/tests/overlay/035
+++ b/tests/overlay/035
@@ -32,10 +32,10 @@ _require_chattr i
 _scratch_mkfs
 
 # Create multiple lowerdirs and upperdir, workdir
-lowerdir1=$OVL_BASE_SCRATCH_MNT/lower1
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir1=$BASE_SCRATCH_MNT/lower1
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
 mkdir -p $lowerdir1 $lowerdir2 $upperdir $workdir
 
 # Mount overlay with lower layers only.
diff --git a/tests/overlay/036 b/tests/overlay/036
index 19a181bb..72a67c0b 100755
--- a/tests/overlay/036
+++ b/tests/overlay/036
@@ -50,12 +50,12 @@ _require_scratch_feature index
 _scratch_mkfs
 
 # Create multiple lowerdirs, upperdirs and workdirs
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-upperdir2=$OVL_BASE_SCRATCH_MNT/upper2
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+upperdir2=$BASE_SCRATCH_MNT/upper2
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 mkdir -p $lowerdir $lowerdir2 $upperdir $upperdir2 $workdir $workdir2
 
 # Mount overlay with lowerdir, upperdir, workdir
diff --git a/tests/overlay/037 b/tests/overlay/037
index 834e1763..b503b96e 100755
--- a/tests/overlay/037
+++ b/tests/overlay/037
@@ -29,11 +29,11 @@ _require_scratch_feature index
 _scratch_mkfs
 
 # Create multiple lowerdirs, upperdirs and workdir
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-upperdir2=$OVL_BASE_SCRATCH_MNT/upper2
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+upperdir2=$BASE_SCRATCH_MNT/upper2
+workdir=$BASE_SCRATCH_MNT/workdir
 mkdir -p $lowerdir $lowerdir2 $upperdir $upperdir2 $workdir
 
 # Mount overlay with lowerdir, upperdir, workdir and index=on
diff --git a/tests/overlay/038 b/tests/overlay/038
index 3e7878e5..ac49f3ef 100755
--- a/tests/overlay/038
+++ b/tests/overlay/038
@@ -24,8 +24,8 @@ _require_test_program "t_dir_type"
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create our test files.
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 
 mkdir -p $lowerdir/test_dir/pure_lower_dir/subdir
@@ -141,10 +141,10 @@ _scratch_mkfs
 OVL_LOWER0=${OVL_LOWER}0
 OVL_LOWER1=${OVL_LOWER}1
 
-middir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER0
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER1
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+middir=$BASE_SCRATCH_MNT/$OVL_LOWER0
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER1
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 mkdir -p $middir
 mkdir -p $lowerdir
diff --git a/tests/overlay/039 b/tests/overlay/039
index fd9e986b..d1c95d6c 100755
--- a/tests/overlay/039
+++ b/tests/overlay/039
@@ -21,8 +21,8 @@ _require_relatime
 # remove all files from previous runs
 _scratch_mkfs
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $upperdir/test
 
 _scratch_mount "-o relatime"
diff --git a/tests/overlay/040 b/tests/overlay/040
index 11c7bf12..842edd46 100755
--- a/tests/overlay/040
+++ b/tests/overlay/040
@@ -35,8 +35,8 @@ _require_chattr i
 _scratch_mkfs
 
 # prepare lower test file
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 mkdir -p $lowerdir
 touch $lowerdir/foo
 
diff --git a/tests/overlay/041 b/tests/overlay/041
index 4d2c830d..b19adea3 100755
--- a/tests/overlay/041
+++ b/tests/overlay/041
@@ -25,7 +25,7 @@ _require_attrs trusted
 _require_test_program "t_dir_type"
 _require_scratch_overlay_features xino
 
-lowerdir=$OVL_BASE_TEST_DIR/$seq-ovl-lower
+lowerdir=$BASE_TEST_DIR/$seq-ovl-lower
 rm -rf $lowerdir
 mkdir $lowerdir
 
@@ -35,8 +35,8 @@ touch $lowerdir/test_file
 
 _scratch_mkfs
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Enabling xino in this test requires that base filesystem inode numbers will
 # not use bit 63 in inode number of the test files, because bit 63 is used by
@@ -146,8 +146,8 @@ $UMOUNT_PROG $SCRATCH_MNT
 _overlay_check_scratch_dirs $lowerdir $upperdir $workdir -o xino=on
 
 # Verify pure lower residing in dir which has another lower layer
-middir=$OVL_BASE_TEST_DIR/$seq-ovl-mid
-lowerdir=$OVL_BASE_TEST_DIR/$seq-ovl-lower
+middir=$BASE_TEST_DIR/$seq-ovl-mid
+lowerdir=$BASE_TEST_DIR/$seq-ovl-lower
 rm -rf $middir
 rm -rf $lowerdir
 mkdir $middir
diff --git a/tests/overlay/042 b/tests/overlay/042
index aaa10da3..3a7413c7 100755
--- a/tests/overlay/042
+++ b/tests/overlay/042
@@ -35,7 +35,7 @@ _require_scratch_feature index
 _scratch_mkfs
 
 # Create lower file
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 touch $lowerdir/0
 
diff --git a/tests/overlay/043 b/tests/overlay/043
index efb99cd5..ed58c006 100755
--- a/tests/overlay/043
+++ b/tests/overlay/043
@@ -35,7 +35,7 @@ _require_test_program "t_dir_type"
 _require_scratch_feature redirect_dir
 _require_scratch_overlay_features xino
 
-lowerdir=$OVL_BASE_TEST_DIR/$seq-ovl-lower
+lowerdir=$BASE_TEST_DIR/$seq-ovl-lower
 rm -rf $lowerdir
 mkdir $lowerdir
 
@@ -50,8 +50,8 @@ $here/src/af_unix $lowerdir/socket
 
 _scratch_mkfs >>$seqres.full 2>&1
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Enable redirect_dir for renaming a merge directory.
 # Enabling xino in this test requires that base filesystem inode numbers will
diff --git a/tests/overlay/044 b/tests/overlay/044
index 08e38dfd..5bfdfc55 100755
--- a/tests/overlay/044
+++ b/tests/overlay/044
@@ -56,7 +56,7 @@ function check_ino_nlink()
 	done
 }
 
-lowerdir=$OVL_BASE_TEST_DIR/$seq-ovl-lower
+lowerdir=$BASE_TEST_DIR/$seq-ovl-lower
 rm -rf $lowerdir
 mkdir $lowerdir
 
@@ -66,8 +66,8 @@ ln $lowerdir/foo $lowerdir/bar
 
 _scratch_mkfs >>$seqres.full 2>&1
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Enable overlay index feature to prevent breaking hardlinks on copy up.
 # Enabling xino in this test requires that base filesystem inode numbers will
diff --git a/tests/overlay/045 b/tests/overlay/045
index c5d75a69..e347c957 100755
--- a/tests/overlay/045
+++ b/tests/overlay/045
@@ -71,10 +71,10 @@ make_redirect_dir()
 }
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
 
 make_test_dirs()
 {
diff --git a/tests/overlay/046 b/tests/overlay/046
index 31066ded..877de077 100755
--- a/tests/overlay/046
+++ b/tests/overlay/046
@@ -96,10 +96,10 @@ check_whiteout()
 }
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
 
 make_test_dirs()
 {
diff --git a/tests/overlay/047 b/tests/overlay/047
index 98c4f07c..31409397 100755
--- a/tests/overlay/047
+++ b/tests/overlay/047
@@ -23,7 +23,7 @@ _require_scratch_feature index
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create 2 hardlinked files in lower
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 echo "zero" >> $lowerdir/foo
 ln $lowerdir/foo $lowerdir/bar
diff --git a/tests/overlay/048 b/tests/overlay/048
index 897e797e..c0df0420 100755
--- a/tests/overlay/048
+++ b/tests/overlay/048
@@ -82,9 +82,9 @@ test_hardlinks_offline()
 	find $workdir/index -mindepth 1 -type c -o -print
 }
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Remove all files from previous tests
 _scratch_mkfs
diff --git a/tests/overlay/049 b/tests/overlay/049
index 3ee500c5..87329b2f 100755
--- a/tests/overlay/049
+++ b/tests/overlay/049
@@ -44,8 +44,8 @@ _require_scratch_feature redirect_dir
 # remove all files from previous runs
 _scratch_mkfs
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 
 # Create redirected dir with copied up file
 create_redirect redirect1
diff --git a/tests/overlay/050 b/tests/overlay/050
index ec936e2a..95d28585 100755
--- a/tests/overlay/050
+++ b/tests/overlay/050
@@ -28,9 +28,9 @@ _require_test_program "open_by_handle"
 _require_scratch_overlay_features index nfs_export
 
 # All overlay dirs are on scratch partition
-lower=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 NUMFILES=1
 
diff --git a/tests/overlay/051 b/tests/overlay/051
index 9404dbba..2118eb32 100755
--- a/tests/overlay/051
+++ b/tests/overlay/051
@@ -45,11 +45,11 @@ _require_scratch_nocheck
 _require_scratch_overlay_features index nfs_export
 
 # Lower is on test partition
-lower=$OVL_BASE_TEST_DIR/$OVL_LOWER-$seq
+lower=$BASE_TEST_DIR/$OVL_LOWER-$seq
 # Upper/work are on scratch partition
-middle=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+middle=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 NUMFILES=1
 
diff --git a/tests/overlay/052 b/tests/overlay/052
index 37402067..e52ee087 100755
--- a/tests/overlay/052
+++ b/tests/overlay/052
@@ -29,10 +29,10 @@ _require_test_program "open_by_handle"
 _require_scratch_overlay_features index nfs_export redirect_dir
 
 # All overlay dirs are on scratch partition
-lower=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-middle=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER.2
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_SCRATCH_MNT/$OVL_LOWER
+middle=$BASE_SCRATCH_MNT/$OVL_LOWER.2
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 NUMFILES=1
 
diff --git a/tests/overlay/053 b/tests/overlay/053
index f7891ace..55a53e29 100755
--- a/tests/overlay/053
+++ b/tests/overlay/053
@@ -47,11 +47,11 @@ _require_scratch_nocheck
 _require_scratch_overlay_features index nfs_export redirect_dir
 
 # Lower is on test partition
-lower=$OVL_BASE_TEST_DIR/$OVL_LOWER-$seq
+lower=$BASE_TEST_DIR/$OVL_LOWER-$seq
 # Upper/work are on scratch partition
-middle=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+middle=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 NUMFILES=1
 
diff --git a/tests/overlay/054 b/tests/overlay/054
index 8d7f026a..0b926e6e 100755
--- a/tests/overlay/054
+++ b/tests/overlay/054
@@ -45,9 +45,9 @@ _require_test_program "open_by_handle"
 _require_scratch_overlay_features index nfs_export redirect_dir
 
 # All overlay dirs are on scratch partition
-lower=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 NUMFILES=1
 
diff --git a/tests/overlay/055 b/tests/overlay/055
index 87a348c9..e659b942 100755
--- a/tests/overlay/055
+++ b/tests/overlay/055
@@ -57,11 +57,11 @@ _require_scratch_nocheck
 _require_scratch_overlay_features index nfs_export redirect_dir
 
 # Lower is on test partition
-lower=$OVL_BASE_TEST_DIR/$OVL_LOWER-$seq
+lower=$BASE_TEST_DIR/$OVL_LOWER-$seq
 # Upper/work are on scratch partition
-middle=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+middle=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 NUMFILES=1
 
diff --git a/tests/overlay/056 b/tests/overlay/056
index 158f34d0..0fb03151 100755
--- a/tests/overlay/056
+++ b/tests/overlay/056
@@ -52,10 +52,10 @@ check_impure()
 }
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
 
 make_test_dirs()
 {
diff --git a/tests/overlay/057 b/tests/overlay/057
index da7ffda3..b2da3b07 100755
--- a/tests/overlay/057
+++ b/tests/overlay/057
@@ -34,11 +34,11 @@ _require_scratch_overlay_features redirect_dir
 _scratch_mkfs
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 mkdir -p $lowerdir $lowerdir2 $upperdir $workdir $workdir2
 mkdir -p $lowerdir/origin
diff --git a/tests/overlay/058 b/tests/overlay/058
index b19a47e3..1b43e9b1 100755
--- a/tests/overlay/058
+++ b/tests/overlay/058
@@ -40,9 +40,9 @@ _require_test_program "open_by_handle"
 _require_scratch_overlay_features index nfs_export
 
 # All overlay dirs are on scratch partition
-lower=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Keep this number > 1, because open_by_handle -rp does faccessat()
 # on file file000000, which makes that dentry connected
diff --git a/tests/overlay/059 b/tests/overlay/059
index c48d2a82..97f1a14e 100755
--- a/tests/overlay/059
+++ b/tests/overlay/059
@@ -45,8 +45,8 @@ _require_scratch_feature redirect_dir
 # remove all files from previous runs
 _scratch_mkfs
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 
 # Create copied up file with origin xattr
 create_origin_ref ref1
diff --git a/tests/overlay/060 b/tests/overlay/060
index bb61fcfa..83e11d4a 100755
--- a/tests/overlay/060
+++ b/tests/overlay/060
@@ -207,11 +207,11 @@ prepare_midlayer()
 }
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 # Tests start here
 echo "== Check Simple Metacopy =="
diff --git a/tests/overlay/061 b/tests/overlay/061
index 14586865..84f88d0b 100755
--- a/tests/overlay/061
+++ b/tests/overlay/061
@@ -26,7 +26,7 @@ _require_xfs_io_command "open"
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create our test files.
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir
 echo "This is old news" > $lowerdir/foo
 
diff --git a/tests/overlay/062 b/tests/overlay/062
index 9a1db741..7fc67b8d 100755
--- a/tests/overlay/062
+++ b/tests/overlay/062
@@ -53,8 +53,8 @@ test_file_handles()
 _scratch_mkfs
 
 # All lower layers are on scratch partition
-lower=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-lower2=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER.2
+lower=$BASE_SCRATCH_MNT/$OVL_LOWER
+lower2=$BASE_SCRATCH_MNT/$OVL_LOWER.2
 lowertestdir=$lower2/testdir
 
 create_test_files $lowertestdir
diff --git a/tests/overlay/063 b/tests/overlay/063
index d9f30606..049b646e 100755
--- a/tests/overlay/063
+++ b/tests/overlay/063
@@ -24,8 +24,8 @@ _require_scratch
 _scratch_mkfs
 
 # Create test file
-lowerdir=${OVL_BASE_SCRATCH_MNT}/${OVL_LOWER}
-upperdir=${OVL_BASE_SCRATCH_MNT}/${OVL_UPPER}
+lowerdir=${BASE_SCRATCH_MNT}/${OVL_LOWER}
+upperdir=${BASE_SCRATCH_MNT}/${OVL_UPPER}
 mkdir -p $lowerdir
 touch ${lowerdir}/file
 
diff --git a/tests/overlay/064 b/tests/overlay/064
index 1f344edc..fa4cb2ee 100755
--- a/tests/overlay/064
+++ b/tests/overlay/064
@@ -21,7 +21,7 @@ _require_scratch_overlay_features metacopy
 _scratch_mkfs
 
 # Create test file
-lowerdir=${OVL_BASE_SCRATCH_MNT}/${OVL_LOWER}
+lowerdir=${BASE_SCRATCH_MNT}/${OVL_LOWER}
 echo "This is lower1" >> ${lowerdir}/file1
 echo "This is lower2" >> ${lowerdir}/file2
 
diff --git a/tests/overlay/065 b/tests/overlay/065
index fb6d6dd1..5ea2bbb5 100755
--- a/tests/overlay/065
+++ b/tests/overlay/065
@@ -49,7 +49,7 @@ _require_scratch_feature index
 _scratch_mkfs
 
 # Create multiple lowerdirs, upperdirs and workdirs
-basedir=$OVL_BASE_SCRATCH_MNT
+basedir=$BASE_SCRATCH_MNT
 lowerdir=$basedir/lower
 upperdir=$basedir/upper
 workdir=$basedir/workdir
diff --git a/tests/overlay/066 b/tests/overlay/066
index b6dc2f67..843bda3c 100755
--- a/tests/overlay/066
+++ b/tests/overlay/066
@@ -36,7 +36,7 @@ _scratch_mkfs
 # hole area in the file, this test at least requires double disk
 # space of the sum of above test files' size.
 
-_require_fs_space $OVL_BASE_SCRATCH_MNT $((((4) + (4096) + (10 * 1024) \
+_require_fs_space $BASE_SCRATCH_MNT $((((4) + (4096) + (10 * 1024) \
 		 + (100 * 1024) + (10 * (1 + 2048) * 12 / 2)) * 2))
 
 do_cmd()
@@ -45,8 +45,8 @@ do_cmd()
 	eval $@ >>$seqres.full
 }
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 testfile="copyup_sparse_test"
 
 # Create a small completely empty hole file(4K).
diff --git a/tests/overlay/067 b/tests/overlay/067
index d3f98f17..65631e96 100755
--- a/tests/overlay/067
+++ b/tests/overlay/067
@@ -28,11 +28,11 @@ _require_test
 _require_scratch_overlay_features xino
 
 # Lower is on test partition
-lower=$OVL_BASE_TEST_DIR/$OVL_LOWER-$seq
+lower=$BASE_TEST_DIR/$OVL_LOWER-$seq
 # Upper/work are on scratch partition
-middle=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+middle=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 rm -rf $lower
 mkdir $lower
diff --git a/tests/overlay/068 b/tests/overlay/068
index 0d33cf12..e017208c 100755
--- a/tests/overlay/068
+++ b/tests/overlay/068
@@ -43,12 +43,12 @@ _require_test_program "open_by_handle"
 _require_scratch_overlay_features index nfs_export redirect_dir
 
 # Lower dir of nested overlay is the scratch overlay mount at SCRATCH_MNT
-upper2=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER.2
-work2=$OVL_BASE_SCRATCH_MNT/$OVL_WORK.2
-mnt2=$OVL_BASE_SCRATCH_MNT/$OVL_MNT.2
+upper2=$BASE_SCRATCH_MNT/$OVL_UPPER.2
+work2=$BASE_SCRATCH_MNT/$OVL_WORK.2
+mnt2=$BASE_SCRATCH_MNT/$OVL_MNT.2
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER/lowertestdir
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER/uppertestdir
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER/lowertestdir
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER/uppertestdir
 lowertestdir=$mnt2/lowertestdir
 uppertestdir=$mnt2/uppertestdir
 NUMFILES=1
diff --git a/tests/overlay/069 b/tests/overlay/069
index 373ab1ee..bce0d971 100755
--- a/tests/overlay/069
+++ b/tests/overlay/069
@@ -44,14 +44,14 @@ _require_test_program "open_by_handle"
 _require_scratch_overlay_features index nfs_export redirect_dir
 
 # Lower overlay lower layer is on test fs, upper is on scratch fs
-lower=$OVL_BASE_TEST_DIR/$OVL_LOWER-$seq
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_TEST_DIR/$OVL_LOWER-$seq
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Lower dir of nested overlay is the scratch overlay mount at SCRATCH_MNT
-upper2=$OVL_BASE_TEST_DIR/$OVL_UPPER.2
-work2=$OVL_BASE_TEST_DIR/$OVL_WORK.2
-mnt2=$OVL_BASE_TEST_DIR/$OVL_MNT.2
+upper2=$BASE_TEST_DIR/$OVL_UPPER.2
+work2=$BASE_TEST_DIR/$OVL_WORK.2
+mnt2=$BASE_TEST_DIR/$OVL_MNT.2
 
 lowerdir=$lower/lowertestdir
 upperdir=$upper/uppertestdir
diff --git a/tests/overlay/070 b/tests/overlay/070
index c64e7907..f4c82a00 100755
--- a/tests/overlay/070
+++ b/tests/overlay/070
@@ -44,13 +44,13 @@ _require_command "$FLOCK_PROG" "flock"
 _require_scratch_overlay_features index nfs_export redirect_dir xino
 _require_loop
 
-lower=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_SCRATCH_MNT/$OVL_LOWER
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 # Lower dir of nested overlay is the scratch overlay mount at SCRATCH_MNT
-upper2=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER.2
-work2=$OVL_BASE_SCRATCH_MNT/$OVL_WORK.2
-mnt2=$OVL_BASE_SCRATCH_MNT/$OVL_MNT.2
+upper2=$BASE_SCRATCH_MNT/$OVL_UPPER.2
+work2=$BASE_SCRATCH_MNT/$OVL_WORK.2
+mnt2=$BASE_SCRATCH_MNT/$OVL_MNT.2
 
 lowerdir=$lower/lowertestdir
 upperdir=$upper/uppertestdir
diff --git a/tests/overlay/071 b/tests/overlay/071
index ef429d41..53586df0 100755
--- a/tests/overlay/071
+++ b/tests/overlay/071
@@ -49,13 +49,13 @@ _require_scratch_overlay_features index nfs_export redirect_dir xino
 _require_loop
 
 # Lower overlay lower layer is on test fs, upper is on scratch fs
-lower=$OVL_BASE_TEST_DIR/$OVL_LOWER-$seq
-upper=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-work=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lower=$BASE_TEST_DIR/$OVL_LOWER-$seq
+upper=$BASE_SCRATCH_MNT/$OVL_UPPER
+work=$BASE_SCRATCH_MNT/$OVL_WORK
 # Lower dir of nested overlay is the scratch overlay mount at SCRATCH_MNT
-upper2=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER.2
-work2=$OVL_BASE_SCRATCH_MNT/$OVL_WORK.2
-mnt2=$OVL_BASE_SCRATCH_MNT/$OVL_MNT.2
+upper2=$BASE_SCRATCH_MNT/$OVL_UPPER.2
+work2=$BASE_SCRATCH_MNT/$OVL_WORK.2
+mnt2=$BASE_SCRATCH_MNT/$OVL_MNT.2
 
 lowerdir=$lower/lowertestdir
 upperdir=$upper/uppertestdir
diff --git a/tests/overlay/072 b/tests/overlay/072
index aedcfb1a..28ae47ab 100755
--- a/tests/overlay/072
+++ b/tests/overlay/072
@@ -30,7 +30,7 @@ _fixed_by_kernel_commit 83552eacdfc0 "ovl: fix WARN_ON nlink drop to zero"
 
 _require_scratch
 
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 
 # Remove all files from previous tests
 _scratch_mkfs
diff --git a/tests/overlay/073 b/tests/overlay/073
index 9c6dd8c5..8f530fd6 100755
--- a/tests/overlay/073
+++ b/tests/overlay/073
@@ -26,9 +26,9 @@ _require_scratch
 # which implies that whiteout sharing is supported
 _require_scratch_overlay_features index
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 
 # Make some testing files in lowerdir.
 # Argument:
diff --git a/tests/overlay/075 b/tests/overlay/075
index 67041242..d678859d 100755
--- a/tests/overlay/075
+++ b/tests/overlay/075
@@ -16,8 +16,8 @@
 _begin_fstest auto quick perms
 
 timmutable=$here/src/t_immutable
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 
 # Override the default cleanup function.
 _cleanup()
diff --git a/tests/overlay/076 b/tests/overlay/076
index fb94dff6..64ef28b0 100755
--- a/tests/overlay/076
+++ b/tests/overlay/076
@@ -33,9 +33,9 @@ _require_chattr i
 _scratch_mkfs
 
 # prepare lower test file
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 mkdir -p $lowerdir
 mkdir $lowerdir/foo
 
diff --git a/tests/overlay/077 b/tests/overlay/077
index 00de0825..85cadaa9 100755
--- a/tests/overlay/077
+++ b/tests/overlay/077
@@ -42,8 +42,8 @@ _scratch_mkfs
 # Create test area with a merge dir, a "former" merge dir,
 # a pure upper dir and impure upper dir. For each case, overlayfs
 # readdir cache is used a bit differently.
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
 
 mkdir -p $lowerdir/merge $lowerdir/former $upperdir/pure $upperdir/impure
 # Lower files in merge dir are listed first
diff --git a/tests/overlay/078 b/tests/overlay/078
index d6df11f6..0a368ff8 100755
--- a/tests/overlay/078
+++ b/tests/overlay/078
@@ -41,9 +41,9 @@ _require_xfs_io_command "syncfs"
 _require_scratch
 _require_scratch_shutdown
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 lowertestfile=$lowerdir/testfile
 uppertestfile=$upperdir/testfile
 testfile=$SCRATCH_MNT/testfile
diff --git a/tests/overlay/079 b/tests/overlay/079
index 4ea4f609..e61048c5 100755
--- a/tests/overlay/079
+++ b/tests/overlay/079
@@ -290,12 +290,12 @@ prepare_midlayer()
 }
 
 # Create test directories
-datadir=$OVL_BASE_SCRATCH_MNT/data
-datadir2=$OVL_BASE_SCRATCH_MNT/data2
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+datadir=$BASE_SCRATCH_MNT/data
+datadir2=$BASE_SCRATCH_MNT/data2
+lowerdir=$BASE_SCRATCH_MNT/lower
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 echo -e "\n== Check no follow to lowerdata layer without redirect =="
 prepare_midlayer
diff --git a/tests/overlay/080 b/tests/overlay/080
index ce5c2375..4e597d73 100755
--- a/tests/overlay/080
+++ b/tests/overlay/080
@@ -36,11 +36,11 @@ lowerdata4="data4"
 lowersize="5"
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 # Check metacopy xattr
 check_metacopy()
diff --git a/tests/overlay/081 b/tests/overlay/081
index 301929c4..041ac943 100755
--- a/tests/overlay/081
+++ b/tests/overlay/081
@@ -20,9 +20,9 @@ _require_scratch_overlay_features uuid
 _scratch_mkfs >>$seqres.full 2>&1
 
 # Create overlay layer with pre-packaged merge dir
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $upperdir/test_dir
 mkdir -p $lowerdir/test_dir
 test_dir=$SCRATCH_MNT/test_dir/
diff --git a/tests/overlay/082 b/tests/overlay/082
index b3262ae5..a0ec8dba 100755
--- a/tests/overlay/082
+++ b/tests/overlay/082
@@ -23,7 +23,7 @@ _require_chattr A
 _scratch_mkfs
 
 # prepare lower test dir with NOATIME flag
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 mkdir -p $lowerdir/testdir
 $CHATTR_PROG +A $lowerdir/testdir >> $seqres.full 2>&1 ||
 	echo "failed to set No_Atime flag on $lowerdir/testdir"
@@ -50,7 +50,7 @@ after=$(stat -c %x $lowerdir/testdir/lnk)
 echo "symlink atime after readlink: $after" >> $seqres.full 2>&1
 
 [ "$before" == "$after" ] || \
-	_notrun "base fs $OVL_BASE_FSTYP does not inherit No_Atime flag on symlink"
+	_notrun "base fs $BASE_FSTYP does not inherit No_Atime flag on symlink"
 
 # mounting overlay
 _scratch_mount
diff --git a/tests/overlay/083 b/tests/overlay/083
index 56e02f8c..2625b881 100755
--- a/tests/overlay/083
+++ b/tests/overlay/083
@@ -29,13 +29,13 @@ _require_scratch_nocheck
 _scratch_mkfs
 
 # Create lowerdirs with special characters
-lowerdir_spaces="$OVL_BASE_SCRATCH_MNT/lower1 with  spaces"
-lowerdir_colons="$OVL_BASE_SCRATCH_MNT/lower2:with::colons"
-lowerdir_commas="$OVL_BASE_SCRATCH_MNT/lower3,with,,commas"
-lowerdir_colons_esc="$OVL_BASE_SCRATCH_MNT/lower2\:with\:\:colons"
-lowerdir_commas_esc="$OVL_BASE_SCRATCH_MNT/lower3\,with\,\,commas"
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir_spaces="$BASE_SCRATCH_MNT/lower1 with  spaces"
+lowerdir_colons="$BASE_SCRATCH_MNT/lower2:with::colons"
+lowerdir_commas="$BASE_SCRATCH_MNT/lower3,with,,commas"
+lowerdir_colons_esc="$BASE_SCRATCH_MNT/lower2\:with\:\:colons"
+lowerdir_commas_esc="$BASE_SCRATCH_MNT/lower3\,with\,\,commas"
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 mkdir -p "$lowerdir_spaces" "$lowerdir_colons" "$lowerdir_commas"
 
 # _overlay_mount_* helpers do not handle special chars well, so execute mount directly.
@@ -65,7 +65,7 @@ mkdir -p "$upperdir" "$workdir"
 # and this test will fail, but the failure would indicate a libmount issue, not
 # a kernel issue.  Therefore, force libmount to use mount(2) syscall, so we only
 # test the kernel fix.
-LIBMOUNT_FORCE_MOUNT2=always _mount -t overlay $OVL_BASE_SCRATCH_DEV $SCRATCH_MNT \
+LIBMOUNT_FORCE_MOUNT2=always _mount -t overlay $BASE_SCRATCH_DEV $SCRATCH_MNT \
 	-o"upperdir=$upperdir,workdir=$workdir,lowerdir=$lowerdir_commas_esc" 2>> $seqres.full || \
 	echo "ERROR: incorrect parsing of escaped comma in lowerdir mount option"
 
diff --git a/tests/overlay/084 b/tests/overlay/084
index 28e9a76d..41a13ed1 100755
--- a/tests/overlay/084
+++ b/tests/overlay/084
@@ -15,7 +15,7 @@ _cleanup()
 {
 	cd /
 	# Unmount nested mounts if things fail
-	$UMOUNT_PROG $OVL_BASE_SCRATCH_MNT/nested  2>/dev/null
+	$UMOUNT_PROG $BASE_SCRATCH_MNT/nested  2>/dev/null
 	rm -rf $tmp
 }
 
@@ -36,11 +36,11 @@ _require_scratch_overlay_xattr_escapes
 # remove all files from previous tests
 _scratch_mkfs
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-middir=$OVL_BASE_SCRATCH_MNT/mid
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-nesteddir=$OVL_BASE_SCRATCH_MNT/nested
+lowerdir=$BASE_SCRATCH_MNT/lower
+middir=$BASE_SCRATCH_MNT/mid
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+nesteddir=$BASE_SCRATCH_MNT/nested
 
 umount_overlay()
 {
@@ -138,7 +138,7 @@ test_xwhiteout()
 
 	_scratch_mkfs
 
-	do_test_xwhiteout $prefix $OVL_BASE_SCRATCH_MNT
+	do_test_xwhiteout $prefix $BASE_SCRATCH_MNT
 }
 
 test_xwhiteout trusted
diff --git a/tests/overlay/085 b/tests/overlay/085
index b644e7ef..24d8ea51 100755
--- a/tests/overlay/085
+++ b/tests/overlay/085
@@ -291,12 +291,12 @@ prepare_midlayer()
 }
 
 # Create test directories
-datadir=$OVL_BASE_SCRATCH_MNT/data
-datadir2=$OVL_BASE_SCRATCH_MNT/data2
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+datadir=$BASE_SCRATCH_MNT/data
+datadir2=$BASE_SCRATCH_MNT/data2
+lowerdir=$BASE_SCRATCH_MNT/lower
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 echo -e "\n== Check no follow to lowerdata layer without redirect =="
 prepare_midlayer
diff --git a/tests/overlay/086 b/tests/overlay/086
index 23c56d07..b0581b74 100755
--- a/tests/overlay/086
+++ b/tests/overlay/086
@@ -22,12 +22,12 @@ _require_scratch_overlay_lowerdir_add_layers
 _scratch_mkfs
 
 # Create lowerdirs with special characters
-lowerdir_spaces="$OVL_BASE_SCRATCH_MNT/lower1 with  spaces"
-lowerdir_colons="$OVL_BASE_SCRATCH_MNT/lower2:with::colons"
-lowerdir_colons_esc="$OVL_BASE_SCRATCH_MNT/lower2\:with\:\:colons"
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
-upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
-workdir=$OVL_BASE_SCRATCH_MNT/$OVL_WORK
+lowerdir_spaces="$BASE_SCRATCH_MNT/lower1 with  spaces"
+lowerdir_colons="$BASE_SCRATCH_MNT/lower2:with::colons"
+lowerdir_colons_esc="$BASE_SCRATCH_MNT/lower2\:with\:\:colons"
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$BASE_SCRATCH_MNT/$OVL_UPPER
+workdir=$BASE_SCRATCH_MNT/$OVL_WORK
 mkdir -p "$lowerdir_spaces" "$lowerdir_colons"
 
 # _overlay_mount_* helpers do not handle lowerdir+,datadir+, so execute mount directly.
diff --git a/tests/overlay/087 b/tests/overlay/087
index 25d02109..82d80839 100755
--- a/tests/overlay/087
+++ b/tests/overlay/087
@@ -36,8 +36,8 @@ _require_scratch_nocheck
 _require_scratch_shutdown_and_syncfs
 _require_metadata_journaling
 
-[ "$OVL_BASE_FSTYP" == "xfs" ] || \
-	_notrun "base fs $OVL_BASE_FSTYP has unknown behavior with syncfs after shutdown"
+[ "$BASE_FSTYP" == "xfs" ] || \
+	_notrun "base fs $BASE_FSTYP has unknown behavior with syncfs after shutdown"
 
 # Reuse the fs formatted when we checked for the shutdown ioctl, and don't
 # bother checking the filesystem afterwards since we never wrote anything.
diff --git a/tests/overlay/088 b/tests/overlay/088
index 27011469..4a9a65c7 100755
--- a/tests/overlay/088
+++ b/tests/overlay/088
@@ -258,12 +258,12 @@ prepare_midlayer()
 }
 
 # Create test directories
-datadir=$OVL_BASE_SCRATCH_MNT/data
-datadir2=$OVL_BASE_SCRATCH_MNT/data2
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+datadir=$BASE_SCRATCH_MNT/data
+datadir2=$BASE_SCRATCH_MNT/data2
+lowerdir=$BASE_SCRATCH_MNT/lower
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 echo -e "\n== Check no follow to lowerdata layer without redirect =="
 prepare_midlayer
diff --git a/tests/overlay/089 b/tests/overlay/089
index af95dd2b..fb1fd7db 100755
--- a/tests/overlay/089
+++ b/tests/overlay/089
@@ -40,11 +40,11 @@ lowerdata4="data4"
 lowersize="5"
 
 # Create test directories
-lowerdir=$OVL_BASE_SCRATCH_MNT/lower
-lowerdir2=$OVL_BASE_SCRATCH_MNT/lower2
-upperdir=$OVL_BASE_SCRATCH_MNT/upper
-workdir=$OVL_BASE_SCRATCH_MNT/workdir
-workdir2=$OVL_BASE_SCRATCH_MNT/workdir2
+lowerdir=$BASE_SCRATCH_MNT/lower
+lowerdir2=$BASE_SCRATCH_MNT/lower2
+upperdir=$BASE_SCRATCH_MNT/upper
+workdir=$BASE_SCRATCH_MNT/workdir
+workdir2=$BASE_SCRATCH_MNT/workdir2
 
 # Check metacopy xattr
 check_metacopy()
diff --git a/tests/overlay/090 b/tests/overlay/090
index 0c9b2148..5ae7deed 100755
--- a/tests/overlay/090
+++ b/tests/overlay/090
@@ -29,12 +29,12 @@ _require_scratch_overlay_redirect_followdata
 _require_scratch_overlay_features redirect_dir metacopy
 _require_scratch_overlay_lowerdata_layers
 
-data=$OVL_BASE_SCRATCH_MNT/data
-l1=$OVL_BASE_SCRATCH_MNT/lower1
-l2=$OVL_BASE_SCRATCH_MNT/lower2
-l3=$OVL_BASE_SCRATCH_MNT/lower3
-upper=$OVL_BASE_SCRATCH_MNT/upper
-work=$OVL_BASE_SCRATCH_MNT/work
+data=$BASE_SCRATCH_MNT/data
+l1=$BASE_SCRATCH_MNT/lower1
+l2=$BASE_SCRATCH_MNT/lower2
+l3=$BASE_SCRATCH_MNT/lower3
+upper=$BASE_SCRATCH_MNT/upper
+work=$BASE_SCRATCH_MNT/work
 layers="$l3:$l2:$l1::$data"
 
 # Make a metacopy file <file> with the redirect <redirect>, for both
@@ -64,7 +64,7 @@ check()
 	_overlay_scratch_mount_dirs "$layers" $upper $work -o $opts
 	case $opts in
 	*userxattr*|*redirect_dir=*)
-		_fs_options $OVL_BASE_SCRATCH_MNT | grep -o redirect_dir=followdata
+		_fs_options $BASE_SCRATCH_MNT | grep -o redirect_dir=followdata
 		;;
 	esac
 	for f; do
diff --git a/tests/overlay/091 b/tests/overlay/091
index 260978e3..e27d956f 100755
--- a/tests/overlay/091
+++ b/tests/overlay/091
@@ -34,7 +34,7 @@ _require_attrs
 _require_chown
 _require_mknod
 
-lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+lowerdir=$BASE_SCRATCH_MNT/$OVL_LOWER
 
 create_lower()
 {
@@ -51,7 +51,7 @@ create_lower()
 
 	# These were not written through the overlay, so it does not have to
 	# sync them.
-	$XFS_IO_PROG -c "syncfs" $OVL_BASE_SCRATCH_MNT
+	$XFS_IO_PROG -c "syncfs" $BASE_SCRATCH_MNT
 }
 
 # Creating a file and copying it up are modifications.  overlayfs remembers them
@@ -180,7 +180,7 @@ do_test()
 		# Only the overlay, the base filesystem stays mounted
 		_unmount $SCRATCH_MNT
 		_scratch_shutdown | tee -a $seqres.full
-		_unmount $OVL_BASE_SCRATCH_MNT
+		_unmount $BASE_SCRATCH_MNT
 	fi
 
 	_scratch_mount -o noatime,$opts
-- 
2.56.0

