Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832508;
	b=tLgXtZJrEKSjZmIEBm2hft0E43Oz3ehKnDlCgO63Omoyy2G8J5kdxCI5eVLw0IIh1rqp
	 gfwecXafX7KzvpbEc9Tl8WbXN+Av6T7YbrW8HsEWRv/6Oez+XToVqS0AHMc1Z8rU0O/El
	 sKPdomlyP07I6tGzIC8XhGUvFf+yxIr0sEzRMXQ2fkXNUIDKPwzbfsiYq9u7YPdOVdBBk
	 yXXR3Yc4u/JBLONR4aEAqN9QkN1Qu4ZUdMrPdrjnq2VZO6WYo9m5mTr9GHsODRwhzYfWw
	 bwfb14Mihfh7M+Zb11WbV7LvwZC6y0qz5JixbjUOH8jIWw8hRC5ZinZItkJ7eE86eGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832508;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EYtnqU0OWhKWxkXMawTiz9d4dlCRLObl1a2P38us9lY=;
	b=2kwwvOWpnlX3Tjc3JnNxsPjPEjeUGdwT7QvZm1tnPg5Z/hSv9DFp8IYe1VSJzvLMQY5j
	 mRUQNP9xaxtgiOVVXhOB1sQdzDzb5zqyOPHfS/fMwa4Q8sKcz06XBUpOxuye5NvwvgD/y
	 +d6bams7P5eJ3ncJEYzOY0Ufp5HOJ0Hd3EeT7sqOQ4EBOoUKq8sMhnEe7OW8D0l+RXLtL
	 NuDWxTjjUSAtzkckKwx/IbvxPLBisbC2i+vv39HaMt9/rRRNEbN1VjFd+LMZLeKfz2Fg3
	 CvUV7reH5KUV8zhqOV9iRNErvzO5/tyU6U9NJ2saAUbRkCEqdCKj6agP6WHOMUu8ZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mnHhpgit;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4DE606A683;
	Mon, 21 Dec 2026 05:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mnHhpgit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797832509; x=1829368509;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EYtnqU0OWhKWxkXMawTiz9d4dlCRLObl1a2P38us9lY=;
  b=mnHhpgitxuV3ON8JbA27Q5gUHmGf+n+/NKnDh/ZehovY8QXrC1cht7pd
   XhPRf+Aqg0511E7bYwGkZFvGIaVIgNNOzm1NbFWkmNLh/VD4pjDbbRVli
   cZB2zWD+WnrHaKxuHPvdDgqbKNXDoXoSeCJClFtk2Vs2gr2yHVlrNnb30
   iwzpS9HqrhonHdUk5vCgHZx3j/pdejAG8ImoD4ytvxy6a85aCD51T6Wfa
   3NuykMfbpJBsvPoag1jVOzJNIMc1AirX6z5znEPHcn85jXsl4OOQTnbSd
   JUBqJMwYKSES5aN1U1ArnoyUGE5JAbwsWu9ULObXyb5U5cGElSLtLLbVU
   w==;
X-CSE-ConnectionGUID: UDbZkW6UTwOUji2dJ27cZA==
X-CSE-MsgGUID: /F8IwmSUQcad0hZNo5EyEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6796874"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6796874"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:55:07 -0800
X-CSE-ConnectionGUID: 01cWjfLOT3mqXZxvFReHpw==
X-CSE-MsgGUID: 8Vfl1NNsTJ+jyqmytSh3bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18522431"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 20 Dec 2026 21:55:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfWMM-000000000Kc-2EA8;
	Mon, 21 Dec 2026 05:54:58 +0000
Date: Mon, 21 Dec 2026 06:54:07 +0100
From: kernel test robot <lkp@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>, linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org, linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>, David Howells <dhowells@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>, Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH v10 11/15] nvme-keyring: Move the PSK key type into a
 separate module
Message-ID: <20261221064410.nKv7bBQg-lkp@intel.com>
References: <20261221000657.335245-12-jarkko@kernel.org>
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
In-Reply-To: <20261221000657.335245-12-jarkko@kernel.org>

Hi Jarkko,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1c7085b7b1c1af7a491a7c8275f02acb853e4045]

url:    https://github.com/intel-lab-lkp/linux/commits/Jarkko-Sakkinen/KEYS-Refund-quota-for-links-removed-by-keyring_gc/20261221-020643
base:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
patch link:    https://lore.kernel.org/r/20261221000657.335245-12-jarkko%40kernel.org
patch subject: [PATCH v10 11/15] nvme-keyring: Move the PSK key type into a separate module
config: powerpc64-randconfig-2003-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221064410.nKv7bBQg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221064410.nKv7bBQg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221064410.nKv7bBQg-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/nvme/common/keyring.c:52:13: error: call to undeclared function 'kzalloc'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      52 |         identity = kzalloc(identity_len, GFP_KERNEL);
         |                    ^
>> drivers/nvme/common/keyring.c:52:11: error: incompatible integer to pointer conversion assigning to 'char *' from 'int' [-Wint-conversion]
      52 |         identity = kzalloc(identity_len, GFP_KERNEL);
         |                  ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/nvme/common/keyring.c:70:3: error: call to undeclared function 'kfree'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      70 |                 kfree(identity);
         |                 ^
   drivers/nvme/common/keyring.c:73:2: error: call to undeclared function 'kfree'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      73 |         kfree(identity);
         |         ^
   drivers/nvme/common/keyring.c:128:3: error: call to undeclared function 'kfree'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     128 |                 kfree(identity);
         |                 ^
   drivers/nvme/common/keyring.c:131:2: error: call to undeclared function 'kfree'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     131 |         kfree(identity);
         |         ^
>> drivers/nvme/common/keyring.c:211:10: error: call to undeclared function 'current_cred'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     211 |                                      current_cred(),
         |                                      ^
   drivers/nvme/common/keyring.c:211:10: note: did you mean 'current_work'?
   include/linux/workqueue.h:660:28: note: 'current_work' declared here
     660 | extern struct work_struct *current_work(void);
         |                            ^
>> drivers/nvme/common/keyring.c:211:10: error: incompatible integer to pointer conversion passing 'int' to parameter of type 'const struct cred *' [-Wint-conversion]
     211 |                                      current_cred(),
         |                                      ^~~~~~~~~~~~~~
   include/linux/key.h:415:25: note: passing argument to parameter 'cred' here
     415 |                                  const struct cred *cred,
         |                                                     ^
   8 errors generated.


vim +/kzalloc +52 drivers/nvme/common/keyring.c

5bc46b49c828a6d Hannes Reinecke   2024-07-22   42  
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   43  static struct key *nvme_tls_psk_lookup(struct key *keyring,
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   44  		const char *hostnqn, const char *subnqn,
79559c753324589 Hannes Reinecke   2024-07-22   45  		u8 hmac, u8 psk_ver, bool generated)
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   46  {
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   47  	char *identity;
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   48  	size_t identity_len = (NVMF_NQN_SIZE) * 2 + 11;
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   49  	key_ref_t keyref;
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   50  	key_serial_t keyring_id;
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   51  
3bac969b16b7bc3 Hannes Reinecke   2023-08-24  @52  	identity = kzalloc(identity_len, GFP_KERNEL);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   53  	if (!identity)
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   54  		return ERR_PTR(-ENOMEM);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   55  
79559c753324589 Hannes Reinecke   2024-07-22   56  	snprintf(identity, identity_len, "NVMe%u%c%02u %s %s",
79559c753324589 Hannes Reinecke   2024-07-22   57  		 psk_ver, generated ? 'G' : 'R', hmac, hostnqn, subnqn);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   58  
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   59  	if (!keyring)
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   60  		keyring = nvme_keyring;
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   61  	keyring_id = key_serial(keyring);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   62  	pr_debug("keyring %x lookup tls psk '%s'\n",
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   63  		 keyring_id, identity);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   64  	keyref = keyring_search(make_key_ref(keyring, true),
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   65  				&nvme_tls_psk_key_type,
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   66  				identity, false);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   67  	if (IS_ERR(keyref)) {
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   68  		pr_debug("lookup tls psk '%s' failed, error %ld\n",
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   69  			 identity, PTR_ERR(keyref));
3bac969b16b7bc3 Hannes Reinecke   2023-08-24  @70  		kfree(identity);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   71  		return ERR_PTR(-ENOKEY);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   72  	}
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   73  	kfree(identity);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   74  
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   75  	return key_ref_to_ptr(keyref);
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   76  }
3bac969b16b7bc3 Hannes Reinecke   2023-08-24   77  
62eb89323cb08f1 Hannes Reinecke   2025-02-24   78  /**
62eb89323cb08f1 Hannes Reinecke   2025-02-24   79   * nvme_tls_psk_refresh - Refresh TLS PSK
62eb89323cb08f1 Hannes Reinecke   2025-02-24   80   * @keyring: Keyring holding the TLS PSK
62eb89323cb08f1 Hannes Reinecke   2025-02-24   81   * @hostnqn: Host NQN to use
62eb89323cb08f1 Hannes Reinecke   2025-02-24   82   * @subnqn: Subsystem NQN to use
62eb89323cb08f1 Hannes Reinecke   2025-02-24   83   * @hmac_id: Hash function identifier
62eb89323cb08f1 Hannes Reinecke   2025-02-24   84   * @data: TLS PSK key material
62eb89323cb08f1 Hannes Reinecke   2025-02-24   85   * @data_len: Length of @data
62eb89323cb08f1 Hannes Reinecke   2025-02-24   86   * @digest: TLS PSK digest
62eb89323cb08f1 Hannes Reinecke   2025-02-24   87   *
62eb89323cb08f1 Hannes Reinecke   2025-02-24   88   * Refresh a generated version 1 TLS PSK with the identity generated
62eb89323cb08f1 Hannes Reinecke   2025-02-24   89   * from @hmac_id, @hostnqn, @subnqn, and @digest in the keyring given
62eb89323cb08f1 Hannes Reinecke   2025-02-24   90   * by @keyring.
62eb89323cb08f1 Hannes Reinecke   2025-02-24   91   *
62eb89323cb08f1 Hannes Reinecke   2025-02-24   92   * Returns the updated key success or an error pointer otherwise.
62eb89323cb08f1 Hannes Reinecke   2025-02-24   93   */
62eb89323cb08f1 Hannes Reinecke   2025-02-24   94  struct key *nvme_tls_psk_refresh(struct key *keyring,
62eb89323cb08f1 Hannes Reinecke   2025-02-24   95  		const char *hostnqn, const char *subnqn, u8 hmac_id,
62eb89323cb08f1 Hannes Reinecke   2025-02-24   96  		u8 *data, size_t data_len, const char *digest)
62eb89323cb08f1 Hannes Reinecke   2025-02-24   97  {
62eb89323cb08f1 Hannes Reinecke   2025-02-24   98  	key_perm_t keyperm =
62eb89323cb08f1 Hannes Reinecke   2025-02-24   99  		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
62eb89323cb08f1 Hannes Reinecke   2025-02-24  100  		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
62eb89323cb08f1 Hannes Reinecke   2025-02-24  101  		KEY_USR_SEARCH | KEY_USR_VIEW | KEY_USR_READ;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  102  	char *identity;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  103  	key_ref_t keyref;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  104  	key_serial_t keyring_id;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  105  	struct key *key;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  106  
62eb89323cb08f1 Hannes Reinecke   2025-02-24  107  	if (!hostnqn || !subnqn || !data || !data_len)
62eb89323cb08f1 Hannes Reinecke   2025-02-24  108  		return ERR_PTR(-EINVAL);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  109  
62eb89323cb08f1 Hannes Reinecke   2025-02-24  110  	identity = kasprintf(GFP_KERNEL, "NVMe1G%02d %s %s %s",
62eb89323cb08f1 Hannes Reinecke   2025-02-24  111  		 hmac_id, hostnqn, subnqn, digest);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  112  	if (!identity)
62eb89323cb08f1 Hannes Reinecke   2025-02-24  113  		return ERR_PTR(-ENOMEM);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  114  
62eb89323cb08f1 Hannes Reinecke   2025-02-24  115  	if (!keyring)
62eb89323cb08f1 Hannes Reinecke   2025-02-24  116  		keyring = nvme_keyring;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  117  	keyring_id = key_serial(keyring);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  118  	pr_debug("keyring %x refresh tls psk '%s'\n",
62eb89323cb08f1 Hannes Reinecke   2025-02-24  119  		 keyring_id, identity);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  120  	keyref = key_create_or_update(make_key_ref(keyring, true),
62eb89323cb08f1 Hannes Reinecke   2025-02-24  121  				"psk", identity, data, data_len,
62eb89323cb08f1 Hannes Reinecke   2025-02-24  122  				keyperm, KEY_ALLOC_NOT_IN_QUOTA |
62eb89323cb08f1 Hannes Reinecke   2025-02-24  123  				      KEY_ALLOC_BUILT_IN |
62eb89323cb08f1 Hannes Reinecke   2025-02-24  124  				      KEY_ALLOC_BYPASS_RESTRICTION);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  125  	if (IS_ERR(keyref)) {
62eb89323cb08f1 Hannes Reinecke   2025-02-24  126  		pr_debug("refresh tls psk '%s' failed, error %ld\n",
62eb89323cb08f1 Hannes Reinecke   2025-02-24  127  			 identity, PTR_ERR(keyref));
62eb89323cb08f1 Hannes Reinecke   2025-02-24  128  		kfree(identity);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  129  		return ERR_PTR(-ENOKEY);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  130  	}
62eb89323cb08f1 Hannes Reinecke   2025-02-24  131  	kfree(identity);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  132  	/*
62eb89323cb08f1 Hannes Reinecke   2025-02-24  133  	 * Set the default timeout to 1 hour
62eb89323cb08f1 Hannes Reinecke   2025-02-24  134  	 * as suggested in TP8018.
62eb89323cb08f1 Hannes Reinecke   2025-02-24  135  	 */
62eb89323cb08f1 Hannes Reinecke   2025-02-24  136  	key = key_ref_to_ptr(keyref);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  137  	key_set_timeout(key, 3600);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  138  	return key;
62eb89323cb08f1 Hannes Reinecke   2025-02-24  139  }
62eb89323cb08f1 Hannes Reinecke   2025-02-24  140  EXPORT_SYMBOL_GPL(nvme_tls_psk_refresh);
62eb89323cb08f1 Hannes Reinecke   2025-02-24  141  
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  142  /*
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  143   * NVMe PSK priority list
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  144   *
79559c753324589 Hannes Reinecke   2024-07-22  145   * 'Retained' PSKs (ie 'generated == false') should be preferred to 'generated'
79559c753324589 Hannes Reinecke   2024-07-22  146   * PSKs, PSKs with hash (psk_ver 1) should be preferred to PSKs without hash
79559c753324589 Hannes Reinecke   2024-07-22  147   * (psk_ver 0), and SHA-384 should be preferred to SHA-256.
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  148   */
2abd2c39ada8200 Christoph Hellwig 2023-12-26  149  static struct nvme_tls_psk_priority_list {
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  150  	bool generated;
79559c753324589 Hannes Reinecke   2024-07-22  151  	u8 psk_ver;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  152  	enum nvme_tcp_tls_cipher cipher;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  153  } nvme_tls_psk_prio[] = {
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  154  	{ .generated = false,
79559c753324589 Hannes Reinecke   2024-07-22  155  	  .psk_ver = 1,
79559c753324589 Hannes Reinecke   2024-07-22  156  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
79559c753324589 Hannes Reinecke   2024-07-22  157  	{ .generated = false,
79559c753324589 Hannes Reinecke   2024-07-22  158  	  .psk_ver = 1,
79559c753324589 Hannes Reinecke   2024-07-22  159  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
79559c753324589 Hannes Reinecke   2024-07-22  160  	{ .generated = false,
79559c753324589 Hannes Reinecke   2024-07-22  161  	  .psk_ver = 0,
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  162  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  163  	{ .generated = false,
79559c753324589 Hannes Reinecke   2024-07-22  164  	  .psk_ver = 0,
79559c753324589 Hannes Reinecke   2024-07-22  165  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
79559c753324589 Hannes Reinecke   2024-07-22  166  	{ .generated = true,
79559c753324589 Hannes Reinecke   2024-07-22  167  	  .psk_ver = 1,
79559c753324589 Hannes Reinecke   2024-07-22  168  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
79559c753324589 Hannes Reinecke   2024-07-22  169  	{ .generated = true,
79559c753324589 Hannes Reinecke   2024-07-22  170  	  .psk_ver = 1,
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  171  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  172  	{ .generated = true,
79559c753324589 Hannes Reinecke   2024-07-22  173  	  .psk_ver = 0,
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  174  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  175  	{ .generated = true,
79559c753324589 Hannes Reinecke   2024-07-22  176  	  .psk_ver = 0,
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  177  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  178  };
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  179  
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  180  /*
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  181   * nvme_tls_psk_default - Return the preferred PSK to use for TLS ClientHello
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  182   */
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  183  key_serial_t nvme_tls_psk_default(struct key *keyring,
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  184  		      const char *hostnqn, const char *subnqn)
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  185  {
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  186  	struct key *tls_key;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  187  	key_serial_t tls_key_id;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  188  	int prio;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  189  
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  190  	for (prio = 0; prio < ARRAY_SIZE(nvme_tls_psk_prio); prio++) {
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  191  		bool generated = nvme_tls_psk_prio[prio].generated;
79559c753324589 Hannes Reinecke   2024-07-22  192  		u8 ver = nvme_tls_psk_prio[prio].psk_ver;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  193  		enum nvme_tcp_tls_cipher cipher = nvme_tls_psk_prio[prio].cipher;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  194  
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  195  		tls_key = nvme_tls_psk_lookup(keyring, hostnqn, subnqn,
79559c753324589 Hannes Reinecke   2024-07-22  196  					      cipher, ver, generated);
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  197  		if (!IS_ERR(tls_key)) {
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  198  			tls_key_id = tls_key->serial;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  199  			key_put(tls_key);
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  200  			return tls_key_id;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  201  		}
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  202  	}
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  203  	return 0;
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  204  }
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  205  EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
501cc6f4aca8dc0 Hannes Reinecke   2023-08-24  206  
706add13676da7a Hannes Reinecke   2023-10-26  207  static int __init nvme_keyring_init(void)
9d77eb52778499a Hannes Reinecke   2023-08-24  208  {
9d77eb52778499a Hannes Reinecke   2023-08-24  209  	nvme_keyring = keyring_alloc(".nvme",
9d77eb52778499a Hannes Reinecke   2023-08-24  210  				     GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
9d77eb52778499a Hannes Reinecke   2023-08-24 @211  				     current_cred(),
9d77eb52778499a Hannes Reinecke   2023-08-24  212  				     (KEY_POS_ALL & ~KEY_POS_SETATTR) |
9d77eb52778499a Hannes Reinecke   2023-08-24  213  				     (KEY_USR_ALL & ~KEY_USR_SETATTR),
9d77eb52778499a Hannes Reinecke   2023-08-24  214  				     KEY_ALLOC_NOT_IN_QUOTA, NULL, NULL);
0cfc8ca0af300f1 Jarkko Sakkinen   2026-12-21  215  	return PTR_ERR_OR_ZERO(nvme_keyring);
9d77eb52778499a Hannes Reinecke   2023-08-24  216  }
9d77eb52778499a Hannes Reinecke   2023-08-24  217  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
