Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118399;
	b=KTuD6O7krcSJE8INhnF6DkMFAs6o2W1eE9Mp20qgsLvL7SbP1376LAEKJDEXihNo0zBM
	 HHJCR981PeP+eEumQ5VUXTAAi0QpFv6epwO4+4cojt+sgzqtJH+ZWixfMCSxY7Sq3bMj3
	 xEJL7MfIxRd6xKFSEgaOufAi7ZP16NSpOWJqLJgxSUUw7ltNPQb+Bv+2ynoR8dHeRuX9b
	 lP/Ovj9e6tyoY6f4fkjvwc1My7XiYDpSTlueHbCa8q/UKdl57x2Mp0EA0sHTcTSb2RUxF
	 89EcF+0Ar+Gbop8aUvVUwUz1Wb9Ykl1Wp8kKxd7iGth6qeD2D8AJJkJ62F0Qv4moc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CuyJJ0bAJVgOh+VMoj1ZkYTqWyTPb2yLwQqUcOnYs+o=;
	b=taaMTe5iWy2gUunXphziOJZegYUbPxnmC0YcbvefaMHRZHuEIbAkBclOEllGaMKmCiYV
	 9CztAyLGhkjgsoT1iGFxh0CxEv/zy8UxuD3NUbLdlUmMRdR9giC63IDglPuRPESybv3r1
	 A04/jDx9lSvqmfbj7WD8ShhFCHGzr8WOgobooPzcm6zf7538athC086aDFUS3WSnlX9F6
	 UP9lwlCtxcfSFZ7H7dKSfg63KJrDXdg4DG6CR685ju7oUA68j99p/fwLuhlQmMTPOglQt
	 /pPoo5gDEEiDwhK4D3QesAstZyolcnmheUMO388P6YoPeYwn0Y/JxwO/08wsyq3g38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGcboMgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D6A79606A31A;
	Sat, 12 Dec 2026 23:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGcboMgs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A36E71F00936;
	Sat, 12 Dec 2026 23:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118399;
	bh=CuyJJ0bAJVgOh+VMoj1ZkYTqWyTPb2yLwQqUcOnYs+o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HGcboMgsQO8n2pl6fVejK9EvgKFg0AjikVVccXXk1EMKyfU4weAYDzaURisKnYXm/
	 ghGff09K6ZtzNhAi8/l8FPQszXZYpAvlXJPnabaXPm9iLUyqYjSV9wfsNJxYTu1G6c
	 P0aDgm8HpOPu0e/CWItwCMA7nyic7wYUrfWM7XqxSzboB/+I5RX/7bqfkjBmw0LJpR
	 +JKV0dVJ76pVet6sLfkWMxKu69jICJ0SO/jRsGPpzpdbkIfWEiu6UfB+opbOyA1SNf
	 QML41J7MgJnOfyPdcmCloLMTmcrydeceQSzeWU5auxCUx2XHi3NwCROHLGGaWLRhe+
	 CnFBEsnzqMGig==
Date: Sun, 13 Dec 2026 01:30:35 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-afs@lists.infradead.org, linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org, Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>, David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>, Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v8 00/14] KEYS: Drop key_type_dead
Message-ID: <ax3ZG8D_fQjmP_ui@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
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
In-Reply-To: <20261212225653.4053928-1-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 12:56:38AM +0200, Jarkko Sakkinen wrote:
> When an LKM unregisters a key type, the garbage collector makes multiple
> passes over the serial tree for collecting live keys of that type, changes
> their type to key_type_dead and destroy the payloads.
> 
> Let  keys and keyring restrictions pin the module that provides their key
> type until the garbage collector releases them. This removes the need for
> key_type_dead and its multi-pass teardown. The user-visible change is that
> rmmod fails while keys or restrictions still pin to the module.
> 
> Subsystems caching their keys need to release them before module unload.
> For keys that can outlive their users, move the key type into a disjoint
> LKM so that the keys do not pin the client module. Reviews of the
> individual subsystem changes would be particularly helpful.

I went through Sashiko issues and they are mostly. I'll update this
probably couple of weeks from now.

No need for separate review better to fix those issues first. It's
important this is now rebased and they are visible (and totally
fixable).

Br, Jarkko
