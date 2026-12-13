Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199680;
	b=vIzOYqaPcnza6B7c8kLX3o3aTAe65y5UCfqnJF1+SXAAD7dlgDYQqIXL0+dqA/67GdDm
	 5wOHJXH4eH+b/S9ONpjjv0D/Lw9yATbTLWGblNJ5vvwAvbMAxyvID6YZRRgnyKFQFTcV3
	 R+LEUfzYq+6pQ1AXVmHqYY0AKoBVExMUQQoNIQhZfW5tikYwkoxpfkLvLyX1+Bxw3pLM+
	 kt/TzhseblK0HxGkwxdt1/rSdfG4QLD0cvmsXVdPeamwRspCZi3j6wb8SR6eZSkq3fV8H
	 v95KHqsqTPsrNrth/LBp+UbWtFqQ62a4HyqbW0B+LkB/5gJl9OSRntCSbblDv+Eu0ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SSGrqbSvfJ5n1WQ9OD3zLrh4XznFtx6IBL8avWL0FKE=;
	b=427F0+Yzj3QP7HVBRGGaxWlukGoKFq5sCvNU9p/Q4Bgghw75yuiLQAEFmEWOrWHqNTwb
	 hb3BGYmYQIP04JqW19wyrDxtDfXb0soO/F7HKhriOEp0EwU5fJsUIIUMkWJYEKKd4/iLd
	 KciM3xOVtAkRWHVOqyGPX/mkvpTDKCRuy/+xZW1KAo36PvhG0FlM/GruD55OMaFiqKhLH
	 jZnO3hwbLRu4QTaJWohabycn7Uk1XDv1PfKhGrvhkslKjXI85Jrh3tEWw/eQW10clS7nQ
	 YBtEfv294KL9/S5tgHlDffqgVhoQJDKP/cSDi3CxQT1D6vS8nIgMqI3+DttWGcmgxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdrfzHWf;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31F3606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdrfzHWf
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5b37994deso42844c88.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199679; x=1797804479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SSGrqbSvfJ5n1WQ9OD3zLrh4XznFtx6IBL8avWL0FKE=;
        b=kdrfzHWfD/tBSV4bRR9xEJEDgz+f10NMoICTDovzjtEHQvbVKr/1Fw/kWLkDq82J9V
         S9KGj88SWzdnNzDD883Qpm0YlEBo5NZKBLktyMIlN8ywNdONz1pbY+DcUyPRqoKLPrgG
         rK2sz8lWCJ/gxm7F/+eBBylM3VWmQqHPuZBW79W81AocT+XZLqvIJDY7yTFBQi/FCuWJ
         EJBstEMzJ9dfpdbOs2mguAhLsnzfe7ka80YwBsMp67ZG4+VWLsZ6/trE+vYagsF8E7qr
         ND5S9DPzbH+1oVyfd6+HPiiT8viwMzoVmHnTyWx4xRwGZmBfavPmuvVkC8MzFDSXdSDJ
         J81g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199679; x=1797804479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SSGrqbSvfJ5n1WQ9OD3zLrh4XznFtx6IBL8avWL0FKE=;
        b=stgfhSg2KUZYyCB0Qnsv8QzS159UHXD1gqk38eiP/F1luxfeCTPBoKbEKaXShL3BmU
         xA443aE0MmDUYtiBnEkVowk3BFMjQ/DPzkc1/56047xa9OUtdZ7nwgQ/i69vGa9XvntJ
         QNxOHtwNmkbPpi/V2PJ5zahJMvmizcTx3R8n+rPo3/NnXTQ12c6/uDAPaLIxbf7DGdfd
         0HOvoQSokM34iml0G6QtXQC6Wsz8BsM98w9bP9QwfyXokTRqCkeSaeSYS+j87fl0sGzB
         c9NUJr2X89g8T5Ooc7+6NtgxzOrvZeYZyzBNOLlKOqqh2g+lzwWmKHcHtBvEzNWki2Kg
         9JSA==
X-Gm-Message-State: APuU4Z+mJAgDrAtKt3PyXpiwEiCCu2CqOiw/IYpjq+4sQQXDYHiuCn2R
	OgGaZ7NH6KcCbqcJRqE2EXgbCYg3kCqarJ5vpjOQvTDRg5nX9o3dWcCG
X-Gm-Gg: AZFdTZczFNnIu4MBSWWGJMFScLAkPkaHNz8pM/xe5WjG8wgSanqgbfKeyODQw9N+Do9
	nrAKs92UTf3kBIu58hoxsfDlgI5dZf18hrhTML7SKlJY3mavDXysZXnsMiqbl1KMgmSSN/3572H
	f6YktB3gB5+764MrOUWwSFzXiCXgYzu+lgDBmxrmxPN/EKCkS1aDvBsTR69SFtLu6I/M1w8As6V
	u/vMtOvFjmQAPktFrirWi2Gbv4AOvRb34d52IbwvN9pNI/HnbzkQyYAs59pfRNdG0vA4J1CrsVk
	zmmNbhYNb0HgDAU1AL5aZyVYFatPOIkIhv6bst5ZGml1avok8semlgUNoxHQA0GASbACaIl+B3V
	3q489xNOjjU8NVtnG50HnpoRilubwG2UkIYGDndAzDOB+FZCEWoEiFpP7N+HC89aTqG2A8URc96
	gmLSZ2f8m3tqiEE95jR4exlOnWkYsPTuNd+z0yzYiEJkgUS3bNFTmLYuIyu2lrFT3OPvGTb5Wwr
	QVqV36vafgePsuT3RCuLHYK9nWMbw/tkObB22FO2Fr6m7uCM2OcYL8tSYFSK6lRfNeaf3RnfbvL
	w6CIC7n39uAdeSHbhWpbdguGd6Ene9uv53sYcQOwU45/PMzgk8QtpSP7zpdsqcmtXB2ehEHxteQ
	pWjiA/lPov0TXl/32pG101RFop3m9Vi3RjmFdRAUdha7kuR5emlOc76+ONJTFz6ecfZG72zTT/U
	RhHqMQjJlTTWAFxQ==
X-Received: by 2002:a05:7023:c9c3:20b0:147:8a40:cdf3 with SMTP id a92af1059eb24-1b625341a2fmr3033847c88.24.1797199678665;
        Sun, 13 Dec 2026 14:07:58 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.07.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:07:58 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 00/12] server41tests: port the NFSv4.0 server tests to NFSv4.1
Date: Mon, 14 Dec 2026 06:07:25 +0800
Message-ID: <20261213220737.5175-1-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series runs the NFSv4.0 server tests against an NFSv4.1 session. The
first patch adds compat40, a decorator that hands a ported test the 4.0
NFS4Client methods it uses, implemented over an NFSv4.1 session. The other
patches port the 4.0 tests by area: VERIFY and NVERIFY, attributes,
filehandle operations, namespace, data, open state, delegations, locks,
reboot, st_spoof.py and COMPOUND, and SECINFO. The ported tests keep the
codes of the 4.0 originals. This adds 557 test codes.

The series depends on "server41tests: tests for NFSv4.1 defects found in
NFS-Ganesha" (3 patches). It is based on those patches on the testing
branch (f684216).

Evan Champion (12):
  server41tests: add compat40 for tests ported from the 4.0 suite
  server41tests: port the VERIFY and NVERIFY tests from the 4.0 suite
  server41tests: port the attribute tests from the 4.0 suite
  server41tests: port the filehandle operation tests from the 4.0 suite
  server41tests: port the namespace tests from the 4.0 suite
  server41tests: port the data tests from the 4.0 suite
  server41tests: port the open state tests from the 4.0 suite
  server41tests: port the delegation tests from the 4.0 suite
  server41tests: port the lock tests from the 4.0 suite
  server41tests: port the reboot tests from the 4.0 suite
  server41tests: port st_spoof.py and the COMPOUND tests from the 4.0
    suite
  server41tests: port the missing SECINFO tests from the 4.0 suite

 nfs4.1/server41tests/__init__.py         |   27 +-
 nfs4.1/server41tests/compat40.py         |  455 ++++++
 nfs4.1/server41tests/environment.py      |   16 +
 nfs4.1/server41tests/st_access.py        |  293 ++++
 nfs4.1/server41tests/st_acl.py           |   74 +
 nfs4.1/server41tests/st_close.py         |  180 +++
 nfs4.1/server41tests/st_commit.py        |  203 +++
 nfs4.1/server41tests/st_compound.py      |   52 +
 nfs4.1/server41tests/st_create.py        |  320 +++++
 nfs4.1/server41tests/st_delegation.py    | 1121 ++++++++++++++-
 nfs4.1/server41tests/st_fslocations.py   |  253 ++++
 nfs4.1/server41tests/st_getattr.py       |  802 +++++++++++
 nfs4.1/server41tests/st_getfh.py         |   91 ++
 nfs4.1/server41tests/st_link.py          |  279 ++++
 nfs4.1/server41tests/st_lock.py          |  893 ++++++++++++
 nfs4.1/server41tests/st_lockt.py         |  237 ++++
 nfs4.1/server41tests/st_locku.py         |  252 ++++
 nfs4.1/server41tests/st_lookup.py        |  638 ++++-----
 nfs4.1/server41tests/st_nverify.py       |  339 +++++
 nfs4.1/server41tests/st_open.py          |  672 +++++++++
 nfs4.1/server41tests/st_opendowngrade.py |  213 +++
 nfs4.1/server41tests/st_putfh.py         |   32 +
 nfs4.1/server41tests/st_putpubfh.py      |   49 +
 nfs4.1/server41tests/st_putrootfh.py     |   20 +
 nfs4.1/server41tests/st_read.py          |  336 +++++
 nfs4.1/server41tests/st_readdir.py       |  316 +++++
 nfs4.1/server41tests/st_readlink.py      |  116 ++
 nfs4.1/server41tests/st_reboot.py        |  312 +++++
 nfs4.1/server41tests/st_remove.py        |  302 ++++
 nfs4.1/server41tests/st_restorefh.py     |  118 ++
 nfs4.1/server41tests/st_savefh.py        |   20 +
 nfs4.1/server41tests/st_secinfo.py       |  134 ++
 nfs4.1/server41tests/st_setattr.py       | 1615 ++++++++++++++++++++++
 nfs4.1/server41tests/st_spoof.py         |   76 +
 nfs4.1/server41tests/st_verify.py        |  850 ++++++------
 nfs4.1/server41tests/st_write.py         |  617 +++++++++
 36 files changed, 11590 insertions(+), 733 deletions(-)
 create mode 100644 nfs4.1/server41tests/compat40.py
 create mode 100644 nfs4.1/server41tests/st_access.py
 create mode 100644 nfs4.1/server41tests/st_acl.py
 create mode 100644 nfs4.1/server41tests/st_close.py
 create mode 100644 nfs4.1/server41tests/st_commit.py
 create mode 100644 nfs4.1/server41tests/st_create.py
 create mode 100644 nfs4.1/server41tests/st_fslocations.py
 create mode 100644 nfs4.1/server41tests/st_getattr.py
 create mode 100644 nfs4.1/server41tests/st_getfh.py
 create mode 100644 nfs4.1/server41tests/st_link.py
 create mode 100644 nfs4.1/server41tests/st_lock.py
 create mode 100644 nfs4.1/server41tests/st_lockt.py
 create mode 100644 nfs4.1/server41tests/st_locku.py
 create mode 100644 nfs4.1/server41tests/st_nverify.py
 create mode 100644 nfs4.1/server41tests/st_opendowngrade.py
 create mode 100644 nfs4.1/server41tests/st_putpubfh.py
 create mode 100644 nfs4.1/server41tests/st_putrootfh.py
 create mode 100644 nfs4.1/server41tests/st_read.py
 create mode 100644 nfs4.1/server41tests/st_readdir.py
 create mode 100644 nfs4.1/server41tests/st_readlink.py
 create mode 100644 nfs4.1/server41tests/st_remove.py
 create mode 100644 nfs4.1/server41tests/st_restorefh.py
 create mode 100644 nfs4.1/server41tests/st_savefh.py
 create mode 100644 nfs4.1/server41tests/st_setattr.py
 create mode 100644 nfs4.1/server41tests/st_spoof.py
 create mode 100644 nfs4.1/server41tests/st_write.py

-- 
2.54.0 (Apple Git-157)

