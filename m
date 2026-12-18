Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596611;
	b=4mkidlC/00REAEYrhF3Ki0MzRpeBVufdpfWAkG90QfsJcRA8ybHp46FeLCAWFn16xbc+
	 05SEhhaFfhKAKQjdFVhJfYKOiXqCy/ijNgAdHTmartLTlhkXvDlNK9O2BK5Kr95gmoN0s
	 GKyoalF6YIHEN4lFY90Yn+X9f8n+17qPG25HoTPCvnyxjFuxYUL8SZItybpUvZcMmu2TE
	 AK5EINMp5dLS9IdpkSaN2L7McUw3uu7+7XYrJC2ziXdyQp8zSopYDkbSE2rodbMHX0qjG
	 WU8ldSQvI77aBTKH+RSp6g3ffNT3o2KTcrV+NrkUKkDnJa914HjxoBvzhMRxpIDhtNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/Qg4FkUxTCnNd3rmjtO7k8kTkPnBa7Dolpcc6oxssf8=;
	b=hcttv8KNcVVM6rA8rLQbIK8X0ia3zMRg9KVMaN4JkHz59tpj5mKrudMVgJHLa4INxQOt
	 paDN2vmDH9slGfKJvtwvlGkqeDMU5HMcq4BohiRfreMC8QnR2818nw89+FRHTQHJI0u1n
	 E7hmpVRZMOLm8biOsa8LLtrooN3RDo7L/GGnXVkbgmNZyoVWfwtWxnrDGn9jOJexQqBSp
	 pnh0Q6yAGU3jxaHyAr3RxZEn5Otu55+j3c2hn/sZGn7kedI1uFB1sCNhwJxZWqcMBcZPb
	 Tp1PqiHDIt4T4YUB7tMqUY8M3crikfcYiYORyQgjekbMKGcOAvhTMrUzqR+gpkIBEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=au7Wa4GI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1F654606A32D;
	Fri, 18 Dec 2026 12:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=au7Wa4GI
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 161431F000D9;
	Fri, 18 Dec 2026 12:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596610;
	bh=/Qg4FkUxTCnNd3rmjtO7k8kTkPnBa7Dolpcc6oxssf8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=au7Wa4GIgLu39GEEBeW/GeAshzmU0ss1Kf4f0LHNyz85O32UIBeU9cSmMfeZ5WZwo
	 Xpt/4PaSPwoFhHiZwkIZ9tFKkbDcapIcg4MrDO43xc5BV03svHwROjxVrDlK91ucUa
	 ryUl9cD81FmziAJqhR7ZovY9Ow8u1yEQbNofJpaw6+0eKWFr31ns3OvAiTYqeS7l2u
	 d3CfUkds/WlUutwmpPuoRqXfWH8NgNtsXR6B3pjphbBUyPJvx9O9hpKh3Sf2DucxT+
	 TLV+pfhKqg1cNGaQj5rKA1jG+3ebbZQgozdoUbtg1Zg6qeLV9U1KQeL1oi9G3XZRSM
	 rwYzQGImsGU5Q==
Date: Fri, 18 Dec 2026 14:23:27 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Sumit Garg <sumit.garg@kernel.org>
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
	Simon Horman <horms@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v8 12/14] KEYS: trusted: Unregister key type on module
 exit in TEE backend
Message-ID: <ayUlv1_uthZAr9yI@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-13-jarkko@kernel.org>
 <179759039768.13118.2126938916442317488.b4-review@b4>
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
In-Reply-To: <179759039768.13118.2126938916442317488.b4-review@b4>

On Fri, Dec 18, 2026 at 04:09:57PM +0530, Sumit Garg wrote:
> > trusted_key_remove() is a TEE client bus .remove() callback that runs
> > when the underlying TEE device unbinds, whereas key_type_trusted is
> > owned by trusted.ko.
> > 
> > Once keys pin trusted.ko and unregister_key_type() no longer reaps
> > extant keys via key_type_dead, unregistering key_type_trusted from
> > trusted_key_remove() can run while trusted keys still exist.
> > 
> > Keep key_type_trusted registered until trusted_tee_exit(), matching the
> > other trusted-key backends, while trusted_key_remove() tears down the
> > TEE session so subsequent TEE operations return -ENODEV.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

Thank you for the reviews.

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Br, Jarkko
