Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197138;
	b=xtlVwNOtSuxBeaCY7CVQg1tHW/nW1VXz04dzuFoEXRswy3+dAWRRuj8u7zCUoJ8rND8l
	 fFQqXO05peZJR4jkPcoz0TfrdeaXzZgwHl4mMxbPOLds8mCijiz4MGcdbfnkFVyJrrLjd
	 tuPdwT5N9SvF/cOTSgRmpEbtcY17di1nMhw9I7STR6C88c1f0IzlVNjTSNaHSUYKwbljr
	 LJ5FRXH+Q8itzjxNEOUOtNMq4c4Yfz45nufxCOkE0uPELflXhZ45lLYFhrJyifT/re9/Y
	 k74ecUarI9AJn4Fd3tKNpMFHNeKFjcXxClcrNUZ2OzJK8tmyjX65LWzhPeoMN1TNYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197138;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bfGsk8FRCeCTljmGL9kv4cKiHWt9VDTcrsCgO2ElMdk=;
	b=2RB11W76BknuJcKwmhczR9KfLAcxDrCsFwVWdY5pGSMfERUWSoW1bNSU97YxlTGS6Eol
	 c5wLiYOHe5hV8uMhBoRvcNHb5FsOBjQJ4MBuLu3IhSD3Df+6h8oa7V/sBeRJPAutOH3UR
	 EcxqjcngAUBbvw3WtFJ0gempI0sWsTvQA5JpfMQxSI/RU59LdV/MaBuulBv7YBOm4WyH8
	 KFxKpPsiY1nz9ZtMCkr+uNvOOUeXMhEbNj7vuYaZs8xhLMgaj8UijlXzNu2UjwAV2DUmZ
	 BlnDYylqfUcgcMiPqieuIjHH1tRNP4i8GTRl8DsegAdHV+w4aE+fcLWoG3ZZX6NnEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AT1YN/Uq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 75633606A327;
	Sun, 13 Dec 2026 21:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT1YN/Uq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 95E941F00936;
	Sun, 13 Dec 2026 21:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197138;
	bh=bfGsk8FRCeCTljmGL9kv4cKiHWt9VDTcrsCgO2ElMdk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AT1YN/Uq/QeAsfhgQLRpPiQkd/nkH13ztGvLVB8NK9y6ywUkALRfQSLtrtJsF/d1u
	 oW0157+v+XRIx0+UC+XrzxvBaQJ0KDPIeNY3rp0+rXHGu1qBNbQQerZOodQ/u53MSC
	 lkjGf/k/RaREd/OjxcbKIcyS5DxnUYoMNs+HS/vlGaeuli9Akk1M9flj7UOwumFP3w
	 rzk3vkiH2/FbNmtNN6ValWAHY3qMZjJzHWYbechLkJPCSzL0OiROnilj1Ai2azLGet
	 +yFmkgJJsX8/bVT+CLnSEC3xjyKqdBywUnPf8FDY/7ZfVSJoIsH2f0Coc82W6MM1uN
	 o6GGi0pXvGl9w==
Date: Sun, 13 Dec 2026 23:23:32 +0200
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
Message-ID: <ax8M1BdQYIepnxeh@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <ax3ZG8D_fQjmP_ui@kernel.org>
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
In-Reply-To: <ax3ZG8D_fQjmP_ui@kernel.org>

On Sun, Dec 13, 2026 at 01:30:35AM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 13, 2026 at 12:56:38AM +0200, Jarkko Sakkinen wrote:
> > When an LKM unregisters a key type, the garbage collector makes multiple
> > passes over the serial tree for collecting live keys of that type, changes
> > their type to key_type_dead and destroy the payloads.
> > 
> > Let  keys and keyring restrictions pin the module that provides their key
> > type until the garbage collector releases them. This removes the need for
> > key_type_dead and its multi-pass teardown. The user-visible change is that
> > rmmod fails while keys or restrictions still pin to the module.
> > 
> > Subsystems caching their keys need to release them before module unload.
> > For keys that can outlive their users, move the key type into a disjoint
> > LKM so that the keys do not pin the client module. Reviews of the
> > individual subsystem changes would be particularly helpful.
> 
> I went through Sashiko issues and they are mostly. I'll update this
> probably couple of weeks from now.
> 
> No need for separate review better to fix those issues first. It's
> important this is now rebased and they are visible (and totally
> fixable).

I got the issues fixed I think. Surpsingly much had happened since last
rebase and this caused many mishaps but there were also mistakes of my
very own. I think I'll send an update after I have cross-checked the
issues one more time.

Br, Jarkko
