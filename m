Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114461;
	b=iiiwj4chaDlYbLMA0b47aDfXJ0kQ8cnQmHVSnyoeGikJnLcErC6JNycryXPamSWGjNUn
	 Aou2nnLZAPsMj+NBSMkM7ffbGGgy73rswiz76GLi6CyG0WMZPSWJ6NX2SOZHKyANMXzpR
	 LXkWdpf6/SLySj8/Rl24jPNSmhYaG6lEAJx4EyD7OVR8+GKuKB3Fkuswb98vztjviQN+c
	 VzJttgcmkRKgH3shT4yD5fQ43eNgwucw35FA7kBtxs/KBQt8YPySnc/37dIxUpumXTdl9
	 R43bpTPvDFahsnrUMHVlT6hbM8BRzYYg3HwNnxt+FcrzyW6c5FyC5d+sAG/pUEivYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cSQRMF9o16LtVtVwpURBnMA4zBQr0n3DoOnEpVsnuIA=;
	b=zbLBH5FFG15+OBuc2zkvSbIH/wS7sLXio4O7YRYZnCrGXmplb+YkYkr9OMI3c+uUDMcO
	 aqCXAkibsz3XQc2T8qIVPiqgE1f5U+kZLHj6MnGXM5XJY9gPzdw6PELBGPTriCyNC7MGV
	 q7zTEqPJRaUCn7hPn7m31brgJfPBQKR5+BOnfsDsrpralydM9DRm14S3YGldFKX5c8+Bm
	 eS65kWRzo4GGXulGHSGYZasG8tsxtenEWPDQRiNqlliEapmm+Pw68TCu4wYaDFUh33qNk
	 GyJJxYPQws5LHhpNfdXbwuF8lE4eEPxIc2fdJfKNg/NC7SUaXeBucjpu5AclevC+Wog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBiR1UzH;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D83606A33A;
	Tue,  1 Dec 2026 08:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D83606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBiR1UzH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796114460; x=1827650460;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cSQRMF9o16LtVtVwpURBnMA4zBQr0n3DoOnEpVsnuIA=;
  b=kBiR1UzHjUmPIQhvGiJGeNLNK3YFiseX+6+g29Kt8pNyXtXBOnzuXgPo
   xAADGNsogxPeyTZr9ICeG/TuOG/wEs52qVNGNHjMpXJANUi+o6G5zMSni
   +agPnRd1Dsv42OXCTpayHC46WgItAVtG1MKodwPZ56BGE5PvGVqclvZ68
   opPOTVoETQC7FQzl3baey14URsaUASJxWqFjWJ+t8hmV5V/8KFZp1vNpi
   hFzwxRxukcPfDRcaujtuxEmWpCIzpIrYRFP5ltAomrAqu7j7gNU/MfBj5
   odiFg1mEB+xn+G0wYrqeMzs/qr4GTA9+VK7Zvifehl7Ai6e/g34NSj+Ua
   w==;
X-CSE-ConnectionGUID: pNVkpwh/T6WDJyiWWq4lZQ==
X-CSE-MsgGUID: uiUKlbL3R5i21A/cdkvL2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4943214"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4943214"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:40:59 -0800
X-CSE-ConnectionGUID: NAK8qW4UTFKnmbMm/U1noQ==
X-CSE-MsgGUID: FohLI0ZySji42tNlkxp7lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13311907"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 00:40:58 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYJPz-00000001cWr-1HJA;
	Tue, 01 Dec 2026 08:40:55 +0000
Date: Tue, 1 Dec 2026 16:40:45 +0800
From: kernel test robot <lkp@intel.com>
To: Avi Kivity <avi@lists.scylladb.com>, linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v1 2/5] nfs: run the direct write completion tail from
 task_work
Message-ID: <20261201162835.FD9ZTWyI-lkp@intel.com>
References: <20261130161103.1972677-3-avi@lists.scylladb.com>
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
In-Reply-To: <20261130161103.1972677-3-avi@lists.scylladb.com>

Hi Avi,

kernel test robot noticed the following build errors:

[auto build test ERROR on trondmy-nfs/linux-next]
[also build test ERROR on linus/master v7.4-rc5 next-20261127]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Avi-Kivity/nfs-complete-direct-writes-inline-when-nothing-is-left-to-do/20261130-180942
base:   git://git.linux-nfs.org/projects/trondmy/linux-nfs.git linux-next
patch link:    https://lore.kernel.org/r/20261130161103.1972677-3-avi%40lists.scylladb.com
patch subject: [PATCH v1 2/5] nfs: run the direct write completion tail from task_work
config: parisc-defconfig (https://download.01.org/0day-ci/archive/20261201/20261201162835.FD9ZTWyI-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201162835.FD9ZTWyI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201162835.FD9ZTWyI-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: fs/nfs/nfs.ko: symbol 'task_work_add' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
