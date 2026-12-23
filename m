Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010618;
	b=GqtytmlPGlSV4tEzUZ/3Hqp3LWUvFJNefl/MA41lCgk8LO59GQaMSJM1qpgcevPVKmjW
	 Qs2hVM5wrHwmWLVXYPgl8J527ga0FrirybfE3kNc0MixgTkAGC1ocblxA30SRu3SWEpWw
	 40qhqjSnOz49hrcAQu0F8LmbQR2zweoX8BY/H79JLJq7e8hDb2vA/gvHv+PVub2oS6aC+
	 a9nMGiuIIGeYvMBdcj9825b1HEBX0k78G2UEJp1hkGBJAfpr6hDmpWce9+m01QH0Kz5Yq
	 q8/oNrrbHmBt5LBmoeZLNfl1gvIH7PnSv5JbaZEg8KUPUOXx7BmoAX7NY60QC4yitiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010618;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ohz9oI61Y8ibC82aUXUU/UeLd/Fh2kuEECquJ4pugN8=;
	b=Sd3uIruf7QO2i3w0G9yhmkANnr1GC/PLhjXigHpr6ffXwzQPRnIhRPDzg73+f1GHjFOq
	 XvVTtEWheLir0fR2QMWr95QacKrGk3qjBr0VsnRaZ+M9lLg9IJES8/Qk1VK+9EIVxPd2C
	 ZjaBWyGzNGX7LugVbbe2IjdCqhJsR/hFsGbBevIBQl8sorJy6D+4st0FUeoHKhATDHurg
	 6PBHuWj/uQK/A2U2DUtmvc6Kyz/Urd0uzA4tMlCPV+w0uRqHVyvb3Yb3g1DxgK1ywqrlZ
	 KZdHf/9qc9Y7ksxkcV4Szh0459B3N72Qt1A9RqNLi0+lzupzHxNgRKSHzShDkUeqZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XstZPBhn;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A086B606A333;
	Wed, 23 Dec 2026 07:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A086B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XstZPBhn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798010617; x=1829546617;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding:in-reply-to;
  bh=ohz9oI61Y8ibC82aUXUU/UeLd/Fh2kuEECquJ4pugN8=;
  b=XstZPBhnpCa2jTAn5ClSt2te5TLicsaOvA6PPdIDgxV3Bdcu5yCu9iJs
   WPyD8GB76rpKZj10qcWupKCpC+MHPU2f68/hy4Fv1aejo3tNEvtACxAwW
   RWjp3/aEDudc/dDeXs4zzMQEU+OwakNao69OYa+IZrQpyzr/NWDPd2AOS
   akxFEwWaqgCYjOAS+EV7E+wNoCxFKDiZIPHjd2FTusFsNNq6ecpyoM+nc
   2He9NdJZv2Lz1jdjuCGbzvOt5fz1Ge4t62BCxcGOsT6WuksAjRzivGPEv
   UTD0VSxVub11Hn26MbIIYHE1VsEP3TYplm/Pwjw4AUhHwdKIkA4qwagyk
   g==;
X-CSE-ConnectionGUID: 2tl1uT4kRv+ZmJAL1tFPNw==
X-CSE-MsgGUID: p3nY7p9CTUOufNEN7YhlIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7061557"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7061557"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:23:37 -0800
X-CSE-ConnectionGUID: 8YAzaXpvSwq7QPJANnpgdw==
X-CSE-MsgGUID: Ba9jzO2HQZ+3bSsOQ5+0+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19484332"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:23:33 -0800
Date: Wed, 23 Dec 2026 15:23:30 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Gary Kim <gakim@janestreet.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-nfs@vger.kernel.org,
	gakim@janestreet.com, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Eric Hagberg <ehagberg@janestreet.com>, stable@vger.kernel.org,
	yi1.lai@intel.com
Subject: Re: [PATCH] nfs: account for folio support in nfs writeback
 congestion
Message-ID: <20261223150624.c305e9ad-lkp@intel.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217163125.1923680-1-gakim@janestreet.com>


Hello,

kernel test robot noticed a 22.2% regression of filebench.sum_operations/s on:


commit: 4e9834f171f4443bbff26f89d78ec07a99eeca38 ("[PATCH] nfs: account for folio support in nfs writeback congestion")
url: https://github.com/intel-lab-lkp/linux/commits/Gary-Kim/nfs-account-for-folio-support-in-nfs-writeback-congestion/20261217-113104
base: https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
patch link: https://lore.kernel.org/all/20261217163125.1923680-1-gakim@janestreet.com/
patch subject: [PATCH] nfs: account for folio support in nfs writeback congestion

testcase: filebench
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 512G memory
parameters:

	disk: 1SSD
	fs: xfs
	fs2: nfsv4
	test: fivestreamwrite.f
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261223150624.c305e9ad-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261223/20261223150624.c305e9ad-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/disk/fs2/fs/kconfig/rootfs/tbox_group/test/testcase:
  gcc-14/performance/1SSD/nfsv4/xfs/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/lkp-spr-2sp5/fivestreamwrite.f/filebench

commit: 
  14f0bcf302 ("Merge tag 'hardening-v7.4-rc8' of git://git.kernel.org/pub/scm/linux/kernel/git/kees/linux")
  4e9834f171 ("[PATCH] nfs: account for folio support in nfs writeback congestion")

14f0bcf3021bd53d 4e9834f171f4443bbff26f89d78 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
      2982 ±  2%     -22.2%       2321 ±  2%  filebench.sum_bytes_mb/s
    178996 ±  2%     -22.2%     139297 ±  2%  filebench.sum_operations
      2983 ±  2%     -22.2%       2321 ±  2%  filebench.sum_operations/s
      1.68 ±  2%     +28.6%       2.15 ±  2%  filebench.sum_time_ms/op
      2983 ±  2%     -22.2%       2321 ±  2%  filebench.sum_writes/s
    203.11           -11.2%     180.40        filebench.time.elapsed_time
    203.11           -11.2%     180.40        filebench.time.elapsed_time.max
 3.771e+08 ±  2%     -21.6%  2.958e+08 ±  2%  filebench.time.file_system_outputs
     20196            -5.1%      19174        filebench.time.minor_page_faults
     13.00 ±  4%     -17.9%      10.67 ±  4%  filebench.time.percent_of_cpu_this_job_got
     27.11 ±  3%     -23.8%      20.65 ±  4%  filebench.time.system_time
     14644 ± 13%     -26.5%      10757 ±  4%  filebench.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

