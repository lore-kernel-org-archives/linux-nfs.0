Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813500;
	b=bgGEqf/P/Vz9MwD6BUXcfPUXpqrwqUFNC9GmtSKRWbl23BuWjWnSknb2L84V5lqLrLeo
	 OnER/MsBSAvL/PRtGasiadB3Im9GIcqtqRstd94ugksiFAyJBX0q+7U4Q17keI0mH9vf9
	 zE1cgRUtqmxDAyBNp5UiYZS+AN8Aq3S/YRVmK15TdFTvjxcZvssoDwSvuQ7QzIOjpWpho
	 zTqW1NDTNich9KgEyL4kb33c7sWTTkdrmssM8TVlltPQtCUytomR4hJkOYF94QpLE/oRd
	 uemdss1j5a1Z1jX/2jFPwNYPam/yH0wwrxGicQ/HrtBSb89fUDIUaLIqLd4RO44MFwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813500;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VvTrBjbPd56KjlzR791tF7oZ5cgm41xWv3NyyrG/rQI=;
	b=v1hlJT8YDM4mrkb6clF6U+LK6IL4X5YSiyMCdq88geKNbWsK12IWk+NUEHNmjn1jYW/P
	 +Hmntal6E41WF09FVTM5+xJmr4togdn+cyWwjRt1q53+O8YLY/q0MBDRYTkJQQoAVTDZ7
	 dn8qyVi427e8Ajp3KIhJBBdel16JsB/Xn4GK/RAwIRp55CHXVlOdiWteG5azTb3pIDrTi
	 Zw7iFzEOvd31uyXZo+O/cQOFwYLa3avaKUx3mAVBkwNe4ULK6Ci6g8PiOXbLKpxRKExok
	 zE5QjHfAfKSwA0zIYSse36N+Jj5lVev3fG3H0L7ogoibc24eeobbOyHfmLt1sctjTUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfuoQpH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5B318606A31A;
	Mon, 21 Dec 2026 00:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfuoQpH3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 29FEB1F000D9;
	Mon, 21 Dec 2026 00:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813499;
	bh=VvTrBjbPd56KjlzR791tF7oZ5cgm41xWv3NyyrG/rQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DfuoQpH3FlHZhdrscMmOzgJcIORGFaQ5u5LWSPBgDatb7/SDGSEIAUbyDTEDLcddB
	 ymLC/KqigpvXniUNSr73uQXVP3kTGbvWUSury/QqWl3mCP7cpHgXybQ98L6m86c1zC
	 v8FTPp22IxIDqVBVozwpNoGnfujOWtRFH9UmT6AecYxsAm63IxTdSnYKP0Iej7pLR2
	 gtBLeouUhRor7KrktxMp/Ij+Vgn0eF1ow4WHaJnFOb2o8/12B7Kn0WlAuhxSAglZMb
	 KFqJYQ3oYcCw0hNC2DuRavbvzaaZJuZOrbFcB0u44/N9Ea6v2Ts8b2XBCExsr2+opC
	 3CInVPE2vsT9Q==
Date: Mon, 21 Dec 2026 02:38:16 +0200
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
Subject: Re: [PATCH v10 00/15] KEYS: Drop key_type_dead
Message-ID: <ayh0-FYG-9Jq5ezB@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <ayhznOESc00XmUlS@kernel.org>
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
In-Reply-To: <ayhznOESc00XmUlS@kernel.org>

On Mon, Dec 21, 2026 at 02:32:32AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 21, 2026 at 02:06:42AM +0200, Jarkko Sakkinen wrote:
> > When a module unregisters a key type, the garbage collector makes several
> > passes over the serial tree to find live keys of that type, change their
> > type to key_type_dead and destroy their payloads.
> > 
> > Let keys and keyring restrictions pin the module that provides their key
> > type. This prevents module unload while the type is in use and removes
> > the need for key_type_dead.
> > 
> > Release cached keys before module unload. Where keys can outlive their
> > users, move the key type into a separate module so that the keys do not
> > pin the client module.
> 
> OK, it's at least better than week ago. Good enough to continue next
> year so spamming stops here for the time being. 

S390 patch went through both Sashiko rounds, which is great.

Br, Jarkko
