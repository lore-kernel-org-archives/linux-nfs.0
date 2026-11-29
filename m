Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980909;
	b=Dqbnjilz5xZ7k6GRtdmiO0VMWrruM2BG7cXHdeYGiCYqb+1ZQ8NsvlEU1ayjOblKvSb0
	 nNqZ5ybqE77ifkBHZbTpJZaCeACSBmBiRBzZLD01njV+xIqtTtj0vdlw8cn7TMejEsDrM
	 oT17vujriSICiSupTQLT2b80+ROUrK6jOqM4IbYPbRhbOJd7jwunfz0VGsqGIPD7tQ8F8
	 +AAGPj8D/0mm+IHYiAxRUA7Li0opKtc7F4Hg+SxhcTyPsZkLdX2zFO5aCJwJMSC22YhkJ
	 zBgiUhOASCvCS3L7D5NbmGr015ac/hVkwnHjeE2r9acA+X4wDe26+MsbQpt29QJMi4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980909;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lE3+/fKBFdzZ8rGgzr/zQ1U5LWbNxMoUvQsY3s6zrrI=;
	b=w/LWKRK/EVB49q+SBo765uI84ozuowjPrcNxJuJuA3NSAEwKMIbqUceqktKajGD4Cc+0
	 RQoH+iD1JOUyh6BqpNbN6PEFfPF/0vrdl9qSH3YWyS+pwSyyJKXRWdHVK5v3FNLtvwcKc
	 qzObOMqzhGusCx4WUgSn4W/1tS2pQhUStYw7cH+urlEIoa9E25BuKtxAi+QR5VxmoYfoS
	 EohZnNI7rB6+K/q52MT5J5WIj120F+ChHcRO2LYSLba0oFYbZ5MFFisYNCVLd9LcLcrx8
	 VS+Vw4GNW5OlGrVjAt7aG5sGEjDtvcGQqh/yfQWSKUm+MfSeoXCe+lZ6m8bYR+sIY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eACrNK9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 510EC606A31C;
	Sun, 29 Nov 2026 19:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eACrNK9D
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CCE661F00896;
	Sun, 29 Nov 2026 19:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980908;
	bh=lE3+/fKBFdzZ8rGgzr/zQ1U5LWbNxMoUvQsY3s6zrrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eACrNK9DQOw5XxFsZyQrPm7xl1KkxVNgIx9Gzhm6kBjRio4txvE0rpsjKQLrJaz+V
	 NcVZOLDxZzfi89OF94Lf86UKJpBnoQtNQHbp4NbNX1cst+NZhyRpHrspzJIpsgqjO5
	 7JX9P7EgDGYkpF5mr8Un3ewP0ZYgDE308EkwgZt6AuLhVitys0rwR+pcu5bHfQmleO
	 RFQX94mmxGHKv1w754jPaS2IKJTjoz+j0Y6VR5VFzUawnpq4kgPn3tHEMDq3ittnGG
	 sR460nSpt+h/GAlyyBXjFzEq5Z4woTxwQuKuh/ABL5tZzwp+vRkyGGmzSnSgqm/fAZ
	 AURWae21pj3eA==
Date: Sun, 29 Nov 2026 21:35:04 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-afs@lists.infradead.org, linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org, samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v7 00/14] KEYS: Drop key_type_dead
Message-ID: <awx-aETVVeXvL8cU@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
 <awxcqd5pArbBbCs9@kernel.org>
 <awx8-p5_ylfbt2Gd@kernel.org>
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
In-Reply-To: <awx8-p5_ylfbt2Gd@kernel.org>

On Sun, Nov 29, 2026 at 09:29:02PM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 07:11:09PM +0200, Jarkko Sakkinen wrote:
> > On Sun, Nov 29, 2026 at 07:05:29PM +0200, Jarkko Sakkinen wrote:
> > > This installation of the series is mainly published due the improved
> > > draining code that filters according to the key type. Teardown is further
> > > softened by a dedicated fail-tolerant WQ and chunked reading.  There is no
> > > rush to merge this but getting the influenced subsystems to review their
> > > part would be important and valuable so that we can start planning
> > > scheduling with likely earliest ETA of v7.6.
> > 
> > v7.5 lands rhashtable migration (from assoc_array). For neither there
> > is a perfect timing to land them as they do a "from old to new
> > world" change but by staging these "vector fixes" the whole process
> > is manageable. Nothing that unusual or unforeseen.
> 
> Although getting patches up to chunk based processing would make sense
> already for v7.5, if that is possible (with a relaxed tone, would be
> nice that's all).
> 
> That would simplify the changes for key_type_dead removal i.e., this
> patch set, and we would get part of the code that needs to work properly
> into production sooner.

For chunked processing I could bring up keygcbench to kselftest. It's
right now a C program with eBPF probe (also in C)  but I probably want
to port it to Python (while keeping already function eBPF probe in C).

That would also help catching up some obvious perf regressions in the
future.

Br, Jarkko
