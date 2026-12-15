Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348334;
	b=Pi10dVxarzbQ9OGtyKcVI+DfEj/kJM5RxkpV0ZmJhwP0JY5m5u0pB7NKwpoMF8uVhVIC
	 V4XLnfbnx66noo3yoYNiyPLRByXUpe9hm9zNMlc4rIFUXc/+Au5ZfP6K6Npr0FQXNVdVt
	 aHnSSMROBOAfUVUkg66iJk+vSvzIlm8T+rGuGvaPRoolZtDzzDDt68+g0nCiVQJIzhCDo
	 XCCNChhGDGmAppmHDjmKlbOmUXbhfZNdZEzuEZ383WcP5uG/xf9+uGm06PhgTERWVKwKB
	 lWlfSK//MbGiMwqk2UD2GbY4B14aAzVd7slR0K6j0VOhqSx3lEmQGKDa1kfevpyus/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c4dnuKLhSgC2+fU0RjJ/6BcSYrP8vQ/+bbPNbR/N+60=;
	b=YwB4DFKqEsjyR7x4hpn3M1C1eT0dCchqmneMwHrHlRxJ5AAw/SgnHC0gAc40GGdZU5pK
	 feh63iGPfAhQ6JGdggO/YP0HCCMCbiW9DCXoROTcqqGbfTGTICISP1r/dcJiMBNmf8KM0
	 RivDlroeSa/czKjzGgVFbwjU+a/8cYi7T03a6Ya++djKxG7YBAX0ptskIp5N4kkHuCNMM
	 tr/guZc/n4snD/y3zJza8eoOYbgKdSGwx+xEWoIZl9Bx3eBG7ik/4LWZy8IfmMA/cic0S
	 7bkPkN701g/3ntjpakptvq6MPK6Lfo6qagak7IDOhqhK5lcfDuNPM1wJgZlbA8P8kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KVqnX/2B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D42606A31D;
	Tue, 15 Dec 2026 15:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVqnX/2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA59D1F01564;
	Tue, 15 Dec 2026 15:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348334;
	bh=c4dnuKLhSgC2+fU0RjJ/6BcSYrP8vQ/+bbPNbR/N+60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KVqnX/2BOwi1WTJz9By+tcS74S3+JOdvc6VRkfRgnYzcg5CDXm1lm6QnXw4wcnRRp
	 yJBb95JCZQFIRQqq0yFWds02wupFl8l8kkWwu5DGHASfaeCfA1UX6HsrwbdQCyWCOO
	 9fa9+zaZuwnmpFC/LJz/3wZmwP9OnrAWF1JIX6TpOYTmcv2ULOzBrMeKn/e0wnU6Ya
	 tbwp72WiBCQlp/Rx1V6aqongBQ3sBjQImu9ODdR1gEv46p0SpVlxFXBu8x+wPtLxx6
	 Stp2iMHVbSFV8OXbXnFXQloA5G6qBVQk3YuJXRtucWZiMCack2JwyaJCK1LPl2NS1x
	 KxDOFL/SHwg7g==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Andrew Stellman <bugs@stellman-greene.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] NFSD: Remove stale default ACL on NFSv4 ACL replacement
Date: Tue, 15 Dec 2026 10:25:30 -0500
Message-ID: <179734832285.85558.4400495715956058243.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214221846.50419-1-bugs@stellman-greene.com>
References: <20261214221846.50419-1-bugs@stellman-greene.com>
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
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 17:18:46 -0500, Andrew Stellman wrote:
> posix_state_to_acl() returns NULL as the default ACL when a
> directory's NFSv4 ACL has no inheritable ACEs. nfsd_setattr() skips
> the default ACL in this case, leaving the old default ACL on the
> directory. Return an empty default ACL for directories, and have
> nfsd_setattr() remove the default ACL only when get_inode_acl() finds
> one.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Remove stale default ACL on NFSv4 ACL replacement
      commit: bf93a92d2a4c4ed632e0c6a84d49e00a35ebb0a2

--
Chuck Lever <cel@kernel.org>
