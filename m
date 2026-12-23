Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989501;
	b=I30xtLlmaJtZBIpt6sBAMIT8IurowHpvCnJeHvQ6+Natkx8ycpwkcVsP/s0GpYt1SITo
	 hfTbOkF2tAw+vIMbxGS7ipfCmvmkpJnzBMFFTh8ml01JZC4+XKzMIgpLSLpzItu+91yh+
	 OrRs7LS3b4X36D3S9VMT0Vrf/5iGijRU2w0euO0X+UGzTUwtk0/IiOzgcTGBR5UtpFPEf
	 O70LsF4zX4SCtiLBKMAnLYUk2Coz/JnK8Jf3myXpl1RzsjrIccB/lRiBk0qdwHhlh6fFD
	 iz4T4ICWi56UkcuKMqi3TQmy+hAdhcVL316c4ssVOQsejEUy3CViOkG/N0hkxFPJXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Cu1QYsIwNpwiq6Gl9QjiIeHajlGvDg0SaB6uGJ1pCIs=;
	b=V3PVEa0Cum3Dh+XgwEuyOnReF09up4+k7T7bsUEO/CallJ8lcqdyYyL+VS9BWWxic+uE
	 NEoKiYcJS07oiOCmEo9p46TiSb0efn7wxjKevkUjdPwbFqUQ/qqkwFcdBZPbjDU79f3vv
	 zZ8prNrcBIDFbjBkzCcyM7WbZvgmNQLnrL06vm52soV4z56oYGNWqHCt4J0DTIrfWurie
	 l8ajDFiofz7/csILFG1sPweC7LEPue05+tk/BzTfkR6i6vIFZvN5YYFgb0R784SJbLodW
	 7LeHEwWw3Hh1QjkyquuKnXYugaHDjt3LzZE0PL27iRsurUE4EaRpkptyDPeRbfJj4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gbZdcnvF;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AA6606A333;
	Wed, 23 Dec 2026 01:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AA6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gbZdcnvF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797989501; x=1829525501;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=Cu1QYsIwNpwiq6Gl9QjiIeHajlGvDg0SaB6uGJ1pCIs=;
  b=gbZdcnvFqBQytY+Om8QdmlnqqK+fy3dUUEr2lL5MC9RvbNTOiP5i4EiT
   E4uYwkNa2txLGZaM4Z43T8p8AsUAAjb+qkgk89qUJ47meAOkBlsK9WCqB
   7oq4BI3WhkRviqDC7IJfhm27nolKclFdMdgOuCa0AubqX4dju9nTNsuv1
   uiZ/xC5NclRsO4SOEc33aon8YBDo3drL9lALY1Qkiv24w9YsxTD6zj+TX
   2IxbnFW2lVx5+vg4ssg2/0jrwEBQ0z12sg0+oxkw+YSpWNCaYnra+QO64
   wIwl0178eY+ryin1XTb9EZShLkZYUBwDv7atrYglmIqHVp3DczbyRb/k/
   g==;
X-CSE-ConnectionGUID: 3w6iHwy+TduFoj5lnMy+qw==
X-CSE-MsgGUID: tshyPCkGQYiRfpAb9TRtWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7165462"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7165462"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:31:32 -0800
X-CSE-ConnectionGUID: 3fjqbmQRRA2wBuyUyZhTkA==
X-CSE-MsgGUID: zrIFjuW4T7+2aifACOVC/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19256269"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:31:25 -0800
Date: Wed, 23 Dec 2026 09:31:22 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, jlayton@kernel.org, cel@kernel.org,
	alex.aring@gmail.com, viro@zeniv.linux.org.uk, brauner@kernel.org,
	jack@suse.cz, tytso@mit.edu, adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
	ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
	okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com,
	rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, mjguzik@gmail.com,
	zhaogongyi@bytedance.com, hi@tychen.cc, linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	dennylin0707@gmail.com, yi1.lai@intel.com
Subject: Re: [PATCH v7 03/10] filelock: block new delegations after a
 recalled one is removed
Message-ID: <20261223091541.29d0d150-lkp@intel.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218104355.47010-4-dennylin0707@gmail.com>


Hello,

kernel test robot noticed "xfstests.generic.787.fail" on:

commit: 7a2658c983213d0baa3ad879b17582451c4722c7 ("[PATCH v7 03/10] filelock: block new delegations after a recalled one is removed")
url: https://github.com/intel-lab-lkp/linux/commits/Hungyu-Lin/filelock-move-nfsd-s-delegation-bloom-filters-into-file-locking/20261218-104346
patch link: https://lore.kernel.org/all/20261218104355.47010-4-dennylin0707@gmail.com/
patch subject: [PATCH v7 03/10] filelock: block new delegations after a recalled one is removed

in testcase: xfstests
version: xfstests-x86_64-71641219-1_20261207
with following parameters:

	disk: 4HDD
	fs: ext4
	test: generic-group-78


config: x86_64-rhel-9.4-func
compiler: gcc-14
test machine: 8 threads Intel(R) Core(TM) i7-6700 CPU @ 3.40GHz (Skylake) with 16G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261223091541.29d0d150-lkp@intel.com


2026-12-22 14:45:52 cd /lkp/benchmarks/xfstests
2026-12-22 14:45:53 export TEST_DIR=/fs/sda1
2026-12-22 14:45:53 export TEST_DEV=/dev/sda1
2026-12-22 14:45:53 export FSTYP=ext4
2026-12-22 14:45:53 export SCRATCH_MNT=/fs/scratch
2026-12-22 14:45:53 mkdir /fs/scratch -p
2026-12-22 14:45:53 export SCRATCH_DEV=/dev/sda4
2026-12-22 14:45:53 sed "s:^:generic/:" /lkp/benchmarks/xfstests/tests/generic-group-78
2026-12-22 14:45:53 ./check -E tests/exclude/ext4 generic/780 generic/781 generic/783 generic/786 generic/787
FSTYP         -- ext4
PLATFORM      -- Linux/x86_64 lkp-skl-d07 7.4.0-rc7+ #1 SMP PREEMPT Tue Dec 22 22:23:42 CST 2026
MKFS_OPTIONS  -- -F /dev/sda4
MOUNT_OPTIONS -- -o acl,user_xattr /dev/sda4 /fs/scratch

generic/780        [not run] /lkp/benchmarks/xfstests/src/file_attr not built
generic/781        [expunged]
generic/783         23s
generic/786        [failed, exit status 1]- output mismatch (see /lkp/benchmarks/xfstests/results//generic/786.out.bad)
    --- /lkp/benchmarks/xfstests/tests/generic/786.out	2026-12-07 18:54:58.000000000 +0000
    +++ /lkp/benchmarks/xfstests/results//generic/786.out.bad	2026-12-22 14:47:04.042356510 +0000
    @@ -1,2 +1,3 @@
     QA output created by 786
    -success!
    +Server reported failure (7)
    +(see /lkp/benchmarks/xfstests/results//generic/786.full for details)
    ...
    (Run 'diff -u /lkp/benchmarks/xfstests/tests/generic/786.out /lkp/benchmarks/xfstests/results//generic/786.out.bad'  to see the entire diff)
generic/787        [failed, exit status 1]- output mismatch (see /lkp/benchmarks/xfstests/results//generic/787.out.bad)
    --- /lkp/benchmarks/xfstests/tests/generic/787.out	2026-12-07 18:54:58.000000000 +0000
    +++ /lkp/benchmarks/xfstests/results//generic/787.out.bad	2026-12-22 14:47:41.873823955 +0000
    @@ -1,2 +1,4 @@
     QA output created by 787
    -success!
    +ls: cannot access '/fs/sda1/dirdeleg': No such file or directory
    +Client reported failure (14)
    +(see /lkp/benchmarks/xfstests/results//generic/787.full for details)
    ...
    (Run 'diff -u /lkp/benchmarks/xfstests/tests/generic/787.out /lkp/benchmarks/xfstests/results//generic/787.out.bad'  to see the entire diff)
Ran: generic/780 generic/783 generic/786 generic/787 Not run: generic/780
Failures: generic/786 generic/787
Failed 2 of 4 tests


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261223/20261223091541.29d0d150-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

