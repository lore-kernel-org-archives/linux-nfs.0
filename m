Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590422;
	b=leQdHxTN5DH+9g/txkpGIzlYQDhcbd/55B1bCRntdFc5cqNPfFYBWpoWjyW96LYYPGwv
	 GyWKvtddmi0qAQDXzDmZ2Ot6/R7MdTUHDqTSGTjYLDlq5HPe0hsYC17JchfsKpkWfZhTM
	 3AomIkSWrP8HF/kSMOQe6VGDARkLa/380xwy9CspCbZFpBlaDyhIBmwwba4+GohcTJlmx
	 4Dyd1FS59C8lDuLg5FnNb7IEpJFHhEiMuVRuMFHTc0UP/LOWKCpn1dCMGr3l7rQnWZh30
	 ZmVgPQPLNOspZk4XH9nrUFXcQKVTtBlj6DD0KSp1fwJcbyBPvcYbN997owLtVC+gcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590422;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GpStetemUrz8HSw14yEa2qWrhsWjcTpqXqOob4nwXDo=;
	b=Pkpl6OVToBHhiZh94nmZ6jHOpooawhHQjh/eCX1uUo3pgPQlu1H0mQFXhTo5G7fLOXSs
	 YrvuJf3nIyzUkAhFzd9v3NDbzO7mia9VuDwEDcYnEs805qwyaDDRRDX4VlHD8J1GAc6d/
	 FYQQ9XwIP7CrAFaele5zQHBMoo6rx2GpNRna+Bn5TKibXz2++dflszZWaq4OE/AhAIXI0
	 bhotBkaxYWeqyvf2yUYhZKaJ1xQmEac8SvuRF3jNE0TsH8vdKCUPaGznBFz+HgoTdEuM+
	 JYzSpooW5fvugU4bt8YSh2RPJu9azFPek3vlWOTQxwMtdNJ9xmXO2gBsK4NoyeYvkRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQwIUUoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEF7606A32D;
	Fri, 18 Dec 2026 10:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQwIUUoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072D81F000D9;
	Fri, 18 Dec 2026 10:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590422;
	bh=GpStetemUrz8HSw14yEa2qWrhsWjcTpqXqOob4nwXDo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aQwIUUoNLE70LnCw1N8vmnBrnGzKD9tUFw/6qHkeYEOGo7GseXnNf0TDzhGIN8FlZ
	 aoUnZA3Uu0xHk0SX1UniRU1meIBwsRsxeme8bis9nqWYVNK6kXYFtzM1XOXG11w7iu
	 G2qwhvQv+Es8kKykWC0rob2cmA5TVsEp2C7EYD4lI7O2RlHaxlsvnmeT+SHEWXjisK
	 NXUfBEpJVqr9N9Ir4SrioIIDMpZyn3T/adRwPixDprWtPpk735Jvf1P929l1dVQPrV
	 FP5iVO3vHsrhOzQU+zVZW89HlIlNje/3t1aN8witAMMHWhGetWc4FsAnC7zbIVZu+t
	 XF1aTTM1b+saw==
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v8 12/14] KEYS: trusted: Unregister key type on module
 exit in TEE backend
From: Sumit Garg <sumit.garg@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-afs@lists.infradead.org, 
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
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Heiko Carstens <hca@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 James Morris <jmorris@namei.org>, Jens Axboe <axboe@kernel.dk>, 
 Jonathan Corbet <corbet@lwn.net>, Keith Busch <kbusch@kernel.org>, 
 Marc Dionne <marc.dionne@auristor.com>, 
 =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>, 
 Mimi Zohar <zohar@linux.ibm.com>, Namjae Jeon <linkinjeon@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>, 
 Paulo Alcantara <pc@manguebit.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Sagi Grimberg <sagi@grimberg.me>, "Serge E. Hallyn" <serge@hallyn.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Shyam Prasad N <sprasad@microsoft.com>, Simon Horman <horms@kernel.org>, 
 Sumit Garg <sumit.garg@kernel.org>, Sven Schnelle <svens@linux.ibm.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Vasily Gorbik <gor@linux.ibm.com>, Willem de Bruijn <willemb@google.com>
In-Reply-To: <20261212225653.4053928-13-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-13-jarkko@kernel.org>
Date: Fri, 18 Dec 2026 16:09:57 +0530
Message-Id: <179759039768.13118.2126938916442317488.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=756; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=ZKRK1gq5A/JcW/GlDMKG0nOprnwhEg+eDzuiuaUDq+0=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVeZtUff//C7f45OeiP+XBqRKNoMqPom4rtDQOW4Y/y
 0o588q6o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZybxEjw2uh+7fjZ6n4p8++
 6MB62en/y2vsZxdOvHKEcVsSt4jHtucM/1O8F7O7BfjIVz/i3NdWHnf9SMt3jq/hPSd6y2IPMZW
 JMwIA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> trusted_key_remove() is a TEE client bus .remove() callback that runs
> when the underlying TEE device unbinds, whereas key_type_trusted is
> owned by trusted.ko.
> 
> Once keys pin trusted.ko and unregister_key_type() no longer reaps
> extant keys via key_type_dead, unregistering key_type_trusted from
> trusted_key_remove() can run while trusted keys still exist.
> 
> Keep key_type_trusted registered until trusted_tee_exit(), matching the
> other trusted-key backends, while trusted_key_remove() tears down the
> TEE session so subsequent TEE operations return -ENODEV.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
