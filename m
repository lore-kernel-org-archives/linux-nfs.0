Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116935;
	b=eoz3XcgPUB9CzJZ9vUCn7hF50YwL1hfaMcafivWwHs8uFWZivsMoOKqK4Yu79pk4DacA
	 K+mrGKgQb5LPI6vCwD7ft1BhIL+2JrAFJH/Pmigh6eKL7eST+eA5j4zF5ipx2cO9jDYnG
	 xRqENl1ohTb9G6DaiZmAZcke1AwnjfL7R3+NkEXzfyXIRT85iYYu5QJl08pgdry2+Stey
	 rDH4oT7rjgUxgxY6jCNq7tCexjaxBJ6RaF3usSTBmyiMat+ZFZQ9+y27BI5pi2geyq1IU
	 55gz1hh9vGi27/KrA7wGcRB7cMMrQYtsfQh36iz3j0tnl2ZHhKv3+6x9jhItxq8OXWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aG+MND21yb9QVTTTLRuuv0kdaYObQt7reU9WFIR15Kw=;
	b=e39g/GzZ5uAl/1mz6rsDxvrapAg89iAJDZz3xD6aDlBdTwMdtsmeNVh5aXrXUwhzsqC2
	 v+btLCB3tDD44oHnI1iR9noIBQqGp64vKoNj2U8Ui/hoV0oR8zyKKOGS/EYU6IrZFd69P
	 jQgLIAZOXgnNMHHgZJ8A6FPFkgdOykK01UeVLCMwhS9qDmxGaudZM8xYm6Y75R+bNRkJC
	 D09MXkT2isQYlyEX6BjaXJA7A1kxAKRQycU9VrsSMNhM4oz5miOtwSh2Wqo/NGyoUvswr
	 ALtVRoFkSsOL9OT5SdC3u2p4ZKCrGr3UlHRjEMY8ECOc8gLU/+8SZpcOOaI1O7/qokQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMCER+NK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C77D9606A31A;
	Sat, 12 Dec 2026 23:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMCER+NK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 994C61F00936;
	Sat, 12 Dec 2026 23:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116935;
	bh=aG+MND21yb9QVTTTLRuuv0kdaYObQt7reU9WFIR15Kw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JMCER+NKnm/Vv7GS4cgwDj2RjPsxUEMS2aTkBt5GMGrXuBY0KTMbhW6i29jlIi9Xo
	 eCPjak/yszl4/pwXMLxdUvwuwdRkWblFeXQEzlkL378lsXU0LUP2A1gFFNLnZC9VX7
	 GxDVbLXBcGNvYCcizHcLodQuclxvFqcR23ErV/X0mSHz/9rIxPTnFVA/DbJg+vdmDD
	 hi9Yk/2FdUj4xldzekFqSIb7kRxRpbuP2553uT3PsrEodsofKo/AXTpsJ8qxfIhWYw
	 3hdHoPaMNaoX7roQv1qvxzSnT4NgDptYoub2oBbkGZfzx+iOIaLJFGHMBMTg+APpUK
	 w1kX+7L41iUjg==
Date: Sun, 13 Dec 2026 01:06:10 +0200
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
	Willem de Bruijn <willemb@google.com>,
	Guicai Ma <maguicai@kylinos.cn>
Subject: Re: [PATCH v8 02/14] KEYS: key_garbage_collector(): process in chunks
Message-ID: <ax3TYjli7KkRP-TC@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-3-jarkko@kernel.org>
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
In-Reply-To: <20261212225653.4053928-3-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 12:56:40AM +0200, Jarkko Sakkinen wrote:
> key_garbage_collector() scans the entire serial tree and destroys all
> unused keys in one work item. As the tree grows, a single invocation
> can occupy a worker for seconds and trigger workqueue lockup warnings.
> 
> Limit each scan and destruction batch to 64 keys. Save the cursor and
> the collection state in key_gc_work and requeue the work to continue.
> Resume destruction without waiting for another RCU grace period, and
> remember requests for a new pass that arrive during collection.
> 
> A previous sweep of chunk sizes from 1 to 1024, with three runs per
> size, found that processing one key at a time reduced variance by 97%
> relative to 64 keys but increased total task time by 133%.
> 
> With identical kernel configurations and default key quotas, keygcbench
> on x86-64 KVM with two vCPUs measured the following GC work item times
> in ms (variance in ms^2):
> 
>                   min       avg       max        variance
> Before
>   unused      111.998   372.831   811.786       97481.035
>   expired       0.001  1374.340  2450.068     1045055.435
>   combined      0.001   873.585  2450.068      822023.313
> After
>   unused        0.007     0.023     6.187           0.019
>   expired       0.002     0.289   700.700          83.489
>   combined      0.002     0.101   700.700          24.504
> 
> Fixes: 0c061b5707ab ("KEYS: Correctly destroy key payloads when their keytype is removed")

Will drop (mishap).

> Link: https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/tree/br2-external/package/keygcbench
> Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
> Tested-by: Guicai Ma <maguicai@kylinos.cn>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Other than that it makes sense to do also this change in order to have a
more stable teardown when draining cached keys.

Br, Jarkko
