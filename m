Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864979;
	b=wfpolsSBH+/LQAVU47uSFQMqeJNE7oI/haNT8Zi3WvXSyUvhcEu2LFVdZGzOChH63IyY
	 rEWU3Parm+IOhyah87Tjja5wpFZbRAKhWI9Vu0KINs8gZatq/FQvsrhuZPkBQF9zy4Uya
	 BOh9OKji+G4tDY84jXExPxOm5ppAHMLgufw2wn1KPriLzvIURef2LoKFNb1UmKB4YhpcS
	 beVW0OriHvsAbn3rmmCzJkOYlsaTkxyXVko5kpLqGIzMfVxmKn5Vejos2euCaV1ei65VP
	 apNyjbeoT3FK3ChDlu5DfnU1qM/m41UU3jjRS9sLmLTkHOnJEZHFrCozwiiI8pboITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864979;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hcxpqUerdkz7Jk7b+MH+J61+06wILfK8gS+uTeMr7nw=;
	b=YT/MNAfmWJJvrgklbCur+0x990voqi0Xiwd/4Qv1+DYEgqks3909KWB2GdPkakAFCvwO
	 s3VUjVzl5zKar/vwy3Os/YaGg2PEtxOXbzf1ZHBLVML+NGw8PfTmLl2CfdWeqeSFGKdW8
	 TZUVrjaTaeSiCG7QCKjWC83sPQtwfarX31L9velSswEnV+dVhjGiRCblPN+V1qKMorWXp
	 7RmyVIBpIkwoLLBJURGQnZA3m4Usbfc5jCPDKqvBn+4P17jRKUjbD263fVJsICf+0Gypx
	 u8m6GSk4Uf9aH2vAtsTtHa3knv3WzHwVuhcBZLL2Wlz1kKxv9nDNUld0OvTLmjicN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nOU/52Cl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 287E6606A31F;
	Sat,  2 Jan 2027 04:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOU/52Cl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 14D941F000C4;
	Sat,  2 Jan 2027 04:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864978;
	bh=hcxpqUerdkz7Jk7b+MH+J61+06wILfK8gS+uTeMr7nw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nOU/52Cl9Os3bGpdsMmam/iyMTyuEOt5ZEsM18n+bHkIWwpTfO+wazu0i6DfANId4
	 cThdYbZYgPipzcISmkYoVutjRscYhYpAp7aGaX+JTTTpM1n4hYrfQFZMYikATzrHkV
	 P5Wb3cmddf4sDUYWnqBx4gfUHh/F2x/aY5q2d8mGbZGUpfBTrCZu5Q4dzt9JfPn/GA
	 OIvDega1u21FhJvhxKx6F8uffVN7s6Pir232GW1cL5pfyUDKhU5cgl62c09ooh/ACL
	 vKU1OArjWAIRWM+mOQwE5DEJrg0wxzz+jAX/u0JL2SinToydccg5dzLDd52o0pUbDn
	 MPL23XnbRbpAg==
Date: Sat, 2 Jan 2027 06:42:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
	samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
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
Subject: Re: [PATCH v11 00/15] KEYS: Drop key_type_dead
Message-ID: <aziATjM_DLcKeGNU@kernel.org>
References: <20270102041823.1606873-1-jarkko@kernel.org>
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
In-Reply-To: <20270102041823.1606873-1-jarkko@kernel.org>

On Sat, Jan 02, 2027 at 06:18:08AM +0200, Jarkko Sakkinen wrote:
> When a module unregisters a key type, the garbage collector makes several
> passes over the serial tree to find live keys of that type, change their
> type to key_type_dead and destroy their payloads.
> 
> Let keys and keyring restrictions pin the module that provides their key
> type. This prevents module unload while the type is in use and removes
> the need for key_type_dead.
> 
> Release cached keys before module unload. Where keys can outlive their
> users, move the key type into a separate module so that the keys do not
> pin the client module.

The remaining Sashiko issues were quite light and easy to resolve. I'll
hold on about week to see if any other bots have something to say.

Br, Jarkko
