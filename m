Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829986;
	b=hE8glTbCJ0AedBvDS6MJbWVjCAuxXOJ+MAJ3Kx5O8QEyTnKvXrUyW2yfZMvUPmLFlix7
	 xk01ZH+0jo4/RPc58kUrNxlGsZdZuzn6WSXW4WJCM/VDvOWUrF11FXhyiJUcR5Pxhi00u
	 hqNEvF7MBrq25fDLyYbxNyVnwJzKjcSN3gSpapmE0k/hhcs6F9cR0OflcayIJdwjprGzr
	 gK3PjHEiQVQlwKh2xfJioBzHmMZe5Jc1EUWAUwlYxO9Cqk9z3d4BOemmC64jU07xiS8e8
	 wxpE+JRoY8ryj2od2sDFik5/P5JuvHa308KmiRU+VxfCa/3Iak5uQgN13EMAvQKI8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=enym9tE1eUGbT8WWv+EzWO6PVPz7+GfI8hZ8NxdDBkQ=;
	b=oInEJOq7VQG79PmjS3O0wSx3NixymDm35YgcKQiGlObte4pJDgAx6bdbxhT1RjQqgsia
	 HkW/+aJBgOlUc/joJlwEwg0F/Q1IdpECq6pucH+0UWr8Und7vTTf2lDHan+9mb5CffRlf
	 7hYltN+IuwfbL2nhMbkj8LTaHmW7lRxUpxnmvSo0SABsN/IGIMiXeDoQmS5K5TsCw1f/O
	 215v7kegCsgyCmkKsb1BMlkWxY1TOpBEMO1EyoZhEGuBU86978qD6A//OXyh1ab5syefE
	 fy4kLBQDya4LPFp/4Wf/HpHf916cs2YBvJJde5AVK75dEjxzUN86hgbE91XCkabLvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKPtdocU;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23109606A31A;
	Mon, 21 Dec 2026 05:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23109606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKPtdocU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797829984; x=1829365984;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=enym9tE1eUGbT8WWv+EzWO6PVPz7+GfI8hZ8NxdDBkQ=;
  b=NKPtdocUHFg1Q3UIp30o9y4wYGm247FowlDTpdC8E+6++6q+PqZCI1Yy
   7cg0twtdUK1a0upUl0s/Mhftqss8UkyIKkT8gz4/9rK5+SXh6AckeEWv5
   fXzPCbKx5Q0KcKaiH6g0AY8oUZO2z7RBRW+/1GFA/7jtAtHSZi6bpqRo1
   GNVkHFONENcRjCl7dJOMW2KJmRkONNfycyLngc55sb3ouFZpViED1ZXEt
   jzaFUv9Yv7i+VVDmxbziOVGkIEzf8+HVA0OvKGQMUgtPA1kQcoBoI4VrN
   q+frM4h7GctIgLvtLXIs9JhzvtyCi6SQGlEowL4fIYfu9TsCwLozWc2yI
   A==;
X-CSE-ConnectionGUID: hZ/ja8HUS0aXRUnv6ptN4w==
X-CSE-MsgGUID: QlAumDH+R9Ckao1aA056VQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6769574"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6769574"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:13:03 -0800
X-CSE-ConnectionGUID: AZtgAOj8Q4Kd8TxdH/8e5Q==
X-CSE-MsgGUID: d0mnKcY5QFqixh8AtHot+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18830341"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 21:12:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfVhe-000000000KF-234q;
	Mon, 21 Dec 2026 05:12:54 +0000
Date: Mon, 21 Dec 2026 06:12:41 +0100
From: kernel test robot <lkp@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Jarkko Sakkinen <jarkko@kernel.org>,
	linux-afs@lists.infradead.org, linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org, Alexander Gordeev <agordeev@linux.ibm.com>,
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
Message-ID: <20261221060646.1wlZl8jZ-lkp@intel.com>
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
config: openrisc-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221060646.1wlZl8jZ-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221060646.1wlZl8jZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221060646.1wlZl8jZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/nvme/common/keyring.c: In function 'nvme_tls_psk_lookup':
>> drivers/nvme/common/keyring.c:52:20: error: implicit declaration of function 'kzalloc'; did you mean 'key_alloc'? [-Wimplicit-function-declaration]
      52 |         identity = kzalloc(identity_len, GFP_KERNEL);
         |                    ^~~~~~~
         |                    key_alloc
>> drivers/nvme/common/keyring.c:52:18: error: assignment to 'char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
      52 |         identity = kzalloc(identity_len, GFP_KERNEL);
         |                  ^
>> drivers/nvme/common/keyring.c:70:17: error: implicit declaration of function 'kfree' [-Wimplicit-function-declaration]
      70 |                 kfree(identity);
         |                 ^~~~~
   drivers/nvme/common/keyring.c: In function 'nvme_keyring_init':
>> drivers/nvme/common/keyring.c:211:38: error: implicit declaration of function 'current_cred'; did you mean 'current_work'? [-Wimplicit-function-declaration]
     211 |                                      current_cred(),
         |                                      ^~~~~~~~~~~~
         |                                      current_work
>> drivers/nvme/common/keyring.c:211:38: error: passing argument 4 of 'keyring_alloc' makes pointer from integer without a cast [-Wint-conversion]
     211 |                                      current_cred(),
         |                                      ^~~~~~~~~~~~~~
         |                                      |
         |                                      int
   In file included from include/linux/key-type.h:11,
                    from drivers/nvme/common/keyring.c:7:
   include/linux/key.h:415:53: note: expected 'const struct cred *' but argument is of type 'int'
     415 |                                  const struct cred *cred,
         |                                  ~~~~~~~~~~~~~~~~~~~^~~~


vim +52 drivers/nvme/common/keyring.c

5bc46b49c828a6 Hannes Reinecke   2024-07-22   42  
3bac969b16b7bc Hannes Reinecke   2023-08-24   43  static struct key *nvme_tls_psk_lookup(struct key *keyring,
3bac969b16b7bc Hannes Reinecke   2023-08-24   44  		const char *hostnqn, const char *subnqn,
79559c75332458 Hannes Reinecke   2024-07-22   45  		u8 hmac, u8 psk_ver, bool generated)
3bac969b16b7bc Hannes Reinecke   2023-08-24   46  {
3bac969b16b7bc Hannes Reinecke   2023-08-24   47  	char *identity;
3bac969b16b7bc Hannes Reinecke   2023-08-24   48  	size_t identity_len = (NVMF_NQN_SIZE) * 2 + 11;
3bac969b16b7bc Hannes Reinecke   2023-08-24   49  	key_ref_t keyref;
3bac969b16b7bc Hannes Reinecke   2023-08-24   50  	key_serial_t keyring_id;
3bac969b16b7bc Hannes Reinecke   2023-08-24   51  
3bac969b16b7bc Hannes Reinecke   2023-08-24  @52  	identity = kzalloc(identity_len, GFP_KERNEL);
3bac969b16b7bc Hannes Reinecke   2023-08-24   53  	if (!identity)
3bac969b16b7bc Hannes Reinecke   2023-08-24   54  		return ERR_PTR(-ENOMEM);
3bac969b16b7bc Hannes Reinecke   2023-08-24   55  
79559c75332458 Hannes Reinecke   2024-07-22   56  	snprintf(identity, identity_len, "NVMe%u%c%02u %s %s",
79559c75332458 Hannes Reinecke   2024-07-22   57  		 psk_ver, generated ? 'G' : 'R', hmac, hostnqn, subnqn);
3bac969b16b7bc Hannes Reinecke   2023-08-24   58  
3bac969b16b7bc Hannes Reinecke   2023-08-24   59  	if (!keyring)
3bac969b16b7bc Hannes Reinecke   2023-08-24   60  		keyring = nvme_keyring;
3bac969b16b7bc Hannes Reinecke   2023-08-24   61  	keyring_id = key_serial(keyring);
3bac969b16b7bc Hannes Reinecke   2023-08-24   62  	pr_debug("keyring %x lookup tls psk '%s'\n",
3bac969b16b7bc Hannes Reinecke   2023-08-24   63  		 keyring_id, identity);
3bac969b16b7bc Hannes Reinecke   2023-08-24   64  	keyref = keyring_search(make_key_ref(keyring, true),
3bac969b16b7bc Hannes Reinecke   2023-08-24   65  				&nvme_tls_psk_key_type,
3bac969b16b7bc Hannes Reinecke   2023-08-24   66  				identity, false);
3bac969b16b7bc Hannes Reinecke   2023-08-24   67  	if (IS_ERR(keyref)) {
3bac969b16b7bc Hannes Reinecke   2023-08-24   68  		pr_debug("lookup tls psk '%s' failed, error %ld\n",
3bac969b16b7bc Hannes Reinecke   2023-08-24   69  			 identity, PTR_ERR(keyref));
3bac969b16b7bc Hannes Reinecke   2023-08-24  @70  		kfree(identity);
3bac969b16b7bc Hannes Reinecke   2023-08-24   71  		return ERR_PTR(-ENOKEY);
3bac969b16b7bc Hannes Reinecke   2023-08-24   72  	}
3bac969b16b7bc Hannes Reinecke   2023-08-24   73  	kfree(identity);
3bac969b16b7bc Hannes Reinecke   2023-08-24   74  
3bac969b16b7bc Hannes Reinecke   2023-08-24   75  	return key_ref_to_ptr(keyref);
3bac969b16b7bc Hannes Reinecke   2023-08-24   76  }
3bac969b16b7bc Hannes Reinecke   2023-08-24   77  
62eb89323cb08f Hannes Reinecke   2025-02-24   78  /**
62eb89323cb08f Hannes Reinecke   2025-02-24   79   * nvme_tls_psk_refresh - Refresh TLS PSK
62eb89323cb08f Hannes Reinecke   2025-02-24   80   * @keyring: Keyring holding the TLS PSK
62eb89323cb08f Hannes Reinecke   2025-02-24   81   * @hostnqn: Host NQN to use
62eb89323cb08f Hannes Reinecke   2025-02-24   82   * @subnqn: Subsystem NQN to use
62eb89323cb08f Hannes Reinecke   2025-02-24   83   * @hmac_id: Hash function identifier
62eb89323cb08f Hannes Reinecke   2025-02-24   84   * @data: TLS PSK key material
62eb89323cb08f Hannes Reinecke   2025-02-24   85   * @data_len: Length of @data
62eb89323cb08f Hannes Reinecke   2025-02-24   86   * @digest: TLS PSK digest
62eb89323cb08f Hannes Reinecke   2025-02-24   87   *
62eb89323cb08f Hannes Reinecke   2025-02-24   88   * Refresh a generated version 1 TLS PSK with the identity generated
62eb89323cb08f Hannes Reinecke   2025-02-24   89   * from @hmac_id, @hostnqn, @subnqn, and @digest in the keyring given
62eb89323cb08f Hannes Reinecke   2025-02-24   90   * by @keyring.
62eb89323cb08f Hannes Reinecke   2025-02-24   91   *
62eb89323cb08f Hannes Reinecke   2025-02-24   92   * Returns the updated key success or an error pointer otherwise.
62eb89323cb08f Hannes Reinecke   2025-02-24   93   */
62eb89323cb08f Hannes Reinecke   2025-02-24   94  struct key *nvme_tls_psk_refresh(struct key *keyring,
62eb89323cb08f Hannes Reinecke   2025-02-24   95  		const char *hostnqn, const char *subnqn, u8 hmac_id,
62eb89323cb08f Hannes Reinecke   2025-02-24   96  		u8 *data, size_t data_len, const char *digest)
62eb89323cb08f Hannes Reinecke   2025-02-24   97  {
62eb89323cb08f Hannes Reinecke   2025-02-24   98  	key_perm_t keyperm =
62eb89323cb08f Hannes Reinecke   2025-02-24   99  		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
62eb89323cb08f Hannes Reinecke   2025-02-24  100  		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
62eb89323cb08f Hannes Reinecke   2025-02-24  101  		KEY_USR_SEARCH | KEY_USR_VIEW | KEY_USR_READ;
62eb89323cb08f Hannes Reinecke   2025-02-24  102  	char *identity;
62eb89323cb08f Hannes Reinecke   2025-02-24  103  	key_ref_t keyref;
62eb89323cb08f Hannes Reinecke   2025-02-24  104  	key_serial_t keyring_id;
62eb89323cb08f Hannes Reinecke   2025-02-24  105  	struct key *key;
62eb89323cb08f Hannes Reinecke   2025-02-24  106  
62eb89323cb08f Hannes Reinecke   2025-02-24  107  	if (!hostnqn || !subnqn || !data || !data_len)
62eb89323cb08f Hannes Reinecke   2025-02-24  108  		return ERR_PTR(-EINVAL);
62eb89323cb08f Hannes Reinecke   2025-02-24  109  
62eb89323cb08f Hannes Reinecke   2025-02-24  110  	identity = kasprintf(GFP_KERNEL, "NVMe1G%02d %s %s %s",
62eb89323cb08f Hannes Reinecke   2025-02-24  111  		 hmac_id, hostnqn, subnqn, digest);
62eb89323cb08f Hannes Reinecke   2025-02-24  112  	if (!identity)
62eb89323cb08f Hannes Reinecke   2025-02-24  113  		return ERR_PTR(-ENOMEM);
62eb89323cb08f Hannes Reinecke   2025-02-24  114  
62eb89323cb08f Hannes Reinecke   2025-02-24  115  	if (!keyring)
62eb89323cb08f Hannes Reinecke   2025-02-24  116  		keyring = nvme_keyring;
62eb89323cb08f Hannes Reinecke   2025-02-24  117  	keyring_id = key_serial(keyring);
62eb89323cb08f Hannes Reinecke   2025-02-24  118  	pr_debug("keyring %x refresh tls psk '%s'\n",
62eb89323cb08f Hannes Reinecke   2025-02-24  119  		 keyring_id, identity);
62eb89323cb08f Hannes Reinecke   2025-02-24  120  	keyref = key_create_or_update(make_key_ref(keyring, true),
62eb89323cb08f Hannes Reinecke   2025-02-24  121  				"psk", identity, data, data_len,
62eb89323cb08f Hannes Reinecke   2025-02-24  122  				keyperm, KEY_ALLOC_NOT_IN_QUOTA |
62eb89323cb08f Hannes Reinecke   2025-02-24  123  				      KEY_ALLOC_BUILT_IN |
62eb89323cb08f Hannes Reinecke   2025-02-24  124  				      KEY_ALLOC_BYPASS_RESTRICTION);
62eb89323cb08f Hannes Reinecke   2025-02-24  125  	if (IS_ERR(keyref)) {
62eb89323cb08f Hannes Reinecke   2025-02-24  126  		pr_debug("refresh tls psk '%s' failed, error %ld\n",
62eb89323cb08f Hannes Reinecke   2025-02-24  127  			 identity, PTR_ERR(keyref));
62eb89323cb08f Hannes Reinecke   2025-02-24  128  		kfree(identity);
62eb89323cb08f Hannes Reinecke   2025-02-24  129  		return ERR_PTR(-ENOKEY);
62eb89323cb08f Hannes Reinecke   2025-02-24  130  	}
62eb89323cb08f Hannes Reinecke   2025-02-24  131  	kfree(identity);
62eb89323cb08f Hannes Reinecke   2025-02-24  132  	/*
62eb89323cb08f Hannes Reinecke   2025-02-24  133  	 * Set the default timeout to 1 hour
62eb89323cb08f Hannes Reinecke   2025-02-24  134  	 * as suggested in TP8018.
62eb89323cb08f Hannes Reinecke   2025-02-24  135  	 */
62eb89323cb08f Hannes Reinecke   2025-02-24  136  	key = key_ref_to_ptr(keyref);
62eb89323cb08f Hannes Reinecke   2025-02-24  137  	key_set_timeout(key, 3600);
62eb89323cb08f Hannes Reinecke   2025-02-24  138  	return key;
62eb89323cb08f Hannes Reinecke   2025-02-24  139  }
62eb89323cb08f Hannes Reinecke   2025-02-24  140  EXPORT_SYMBOL_GPL(nvme_tls_psk_refresh);
62eb89323cb08f Hannes Reinecke   2025-02-24  141  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  142  /*
501cc6f4aca8dc Hannes Reinecke   2023-08-24  143   * NVMe PSK priority list
501cc6f4aca8dc Hannes Reinecke   2023-08-24  144   *
79559c75332458 Hannes Reinecke   2024-07-22  145   * 'Retained' PSKs (ie 'generated == false') should be preferred to 'generated'
79559c75332458 Hannes Reinecke   2024-07-22  146   * PSKs, PSKs with hash (psk_ver 1) should be preferred to PSKs without hash
79559c75332458 Hannes Reinecke   2024-07-22  147   * (psk_ver 0), and SHA-384 should be preferred to SHA-256.
501cc6f4aca8dc Hannes Reinecke   2023-08-24  148   */
2abd2c39ada820 Christoph Hellwig 2023-12-26  149  static struct nvme_tls_psk_priority_list {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  150  	bool generated;
79559c75332458 Hannes Reinecke   2024-07-22  151  	u8 psk_ver;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  152  	enum nvme_tcp_tls_cipher cipher;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  153  } nvme_tls_psk_prio[] = {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  154  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  155  	  .psk_ver = 1,
79559c75332458 Hannes Reinecke   2024-07-22  156  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
79559c75332458 Hannes Reinecke   2024-07-22  157  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  158  	  .psk_ver = 1,
79559c75332458 Hannes Reinecke   2024-07-22  159  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
79559c75332458 Hannes Reinecke   2024-07-22  160  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  161  	  .psk_ver = 0,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  162  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  163  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  164  	  .psk_ver = 0,
79559c75332458 Hannes Reinecke   2024-07-22  165  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
79559c75332458 Hannes Reinecke   2024-07-22  166  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  167  	  .psk_ver = 1,
79559c75332458 Hannes Reinecke   2024-07-22  168  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
79559c75332458 Hannes Reinecke   2024-07-22  169  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  170  	  .psk_ver = 1,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  171  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  172  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  173  	  .psk_ver = 0,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  174  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  175  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  176  	  .psk_ver = 0,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  177  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  178  };
501cc6f4aca8dc Hannes Reinecke   2023-08-24  179  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  180  /*
501cc6f4aca8dc Hannes Reinecke   2023-08-24  181   * nvme_tls_psk_default - Return the preferred PSK to use for TLS ClientHello
501cc6f4aca8dc Hannes Reinecke   2023-08-24  182   */
501cc6f4aca8dc Hannes Reinecke   2023-08-24  183  key_serial_t nvme_tls_psk_default(struct key *keyring,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  184  		      const char *hostnqn, const char *subnqn)
501cc6f4aca8dc Hannes Reinecke   2023-08-24  185  {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  186  	struct key *tls_key;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  187  	key_serial_t tls_key_id;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  188  	int prio;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  189  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  190  	for (prio = 0; prio < ARRAY_SIZE(nvme_tls_psk_prio); prio++) {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  191  		bool generated = nvme_tls_psk_prio[prio].generated;
79559c75332458 Hannes Reinecke   2024-07-22  192  		u8 ver = nvme_tls_psk_prio[prio].psk_ver;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  193  		enum nvme_tcp_tls_cipher cipher = nvme_tls_psk_prio[prio].cipher;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  194  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  195  		tls_key = nvme_tls_psk_lookup(keyring, hostnqn, subnqn,
79559c75332458 Hannes Reinecke   2024-07-22  196  					      cipher, ver, generated);
501cc6f4aca8dc Hannes Reinecke   2023-08-24  197  		if (!IS_ERR(tls_key)) {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  198  			tls_key_id = tls_key->serial;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  199  			key_put(tls_key);
501cc6f4aca8dc Hannes Reinecke   2023-08-24  200  			return tls_key_id;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  201  		}
501cc6f4aca8dc Hannes Reinecke   2023-08-24  202  	}
501cc6f4aca8dc Hannes Reinecke   2023-08-24  203  	return 0;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  204  }
501cc6f4aca8dc Hannes Reinecke   2023-08-24  205  EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
501cc6f4aca8dc Hannes Reinecke   2023-08-24  206  
706add13676da7 Hannes Reinecke   2023-10-26  207  static int __init nvme_keyring_init(void)
9d77eb52778499 Hannes Reinecke   2023-08-24  208  {
9d77eb52778499 Hannes Reinecke   2023-08-24  209  	nvme_keyring = keyring_alloc(".nvme",
9d77eb52778499 Hannes Reinecke   2023-08-24  210  				     GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
9d77eb52778499 Hannes Reinecke   2023-08-24 @211  				     current_cred(),
9d77eb52778499 Hannes Reinecke   2023-08-24  212  				     (KEY_POS_ALL & ~KEY_POS_SETATTR) |
9d77eb52778499 Hannes Reinecke   2023-08-24  213  				     (KEY_USR_ALL & ~KEY_USR_SETATTR),
9d77eb52778499 Hannes Reinecke   2023-08-24  214  				     KEY_ALLOC_NOT_IN_QUOTA, NULL, NULL);
0cfc8ca0af300f Jarkko Sakkinen   2026-12-21  215  	return PTR_ERR_OR_ZERO(nvme_keyring);
9d77eb52778499 Hannes Reinecke   2023-08-24  216  }
9d77eb52778499 Hannes Reinecke   2023-08-24  217  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
