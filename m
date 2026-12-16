Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446171;
	b=S/F9qUq/aeVdK4FOSS4V/uT7DN4kAeJ+IkTwv7feY+3hiowmpINAdI2UD1we3JB1Woix
	 68ely14oDFVa3ADLgN1o/zcc1mknZD6syI3Odpc8PIx7jJXz/Fw+M7e3fiJIotL0sU10q
	 1OuI7jHqdpQ9F1xk6JpQxaGAPL4e49ANrLIcfpvG6PdXvCBDr9ppBXXuwOIRqMX4AbkxB
	 DO7K8q3BHYdlkZFAkdNU5AbQbgnf2qbK1HQJW/qAM78cpLI6jJEUVwInn1dW4z3aUjwpV
	 g9D3RHxK/W8VF53JKZcyeCTM6qrU81AFv8faDVVjbjtVuNINeO78TELoHkesXkR8m5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gPvxziNFtpwVzNw+BAqNjIxVYTOFxZzAt5kRWxMOWgQ=;
	b=4hrPH3lNMdqUciz3ttFocisfaaQuXxvSK5Q4t7RnMD3ugqmUgevo84LQ1N+q/5HoGYRh
	 SMHRBlCuyinmGSPbyUqk08xGKEXReAL1tihssUWNsz8/yUKISz7XPeJlyu+oSzb4l7yd0
	 twYaR+u/dohCmJz+lU87rEXhwkWgPRphIihSWTGCbX35EGg9XPNrqaUntujwgB0aCIM7L
	 U4vXhHVzk8H6QwvXLN//Gp0/hsuFEaW/IWAM1yeM2uFfPtJ+4BtgxrJ+M3WcumpwuqrU/
	 EG5/EwjbuAss3nq2b4fpJ3XIJPUHX2wvdxnVKO7LpCU0w5ePFlyvgIYI1wDsz894TXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiimgkUa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE7A606A31D;
	Wed, 16 Dec 2026 18:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiimgkUa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47F471F00936;
	Wed, 16 Dec 2026 18:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446171;
	bh=gPvxziNFtpwVzNw+BAqNjIxVYTOFxZzAt5kRWxMOWgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MiimgkUaV9Wm2gqfM2WbhbROrhiMWDrsXSXoRFqI6ipxKIXmLiS6NWg6bAJjdNj2U
	 WlKEUzfqc1VhzQL+T1kCaFprZdL/Ae5k4kqZFqaZ5c8mOFk5o8zh+RKc3ABSu78yyw
	 AjsYOKo3auW8NOFcIrRPDRYbYK2G8O/AlWZr8Dp+0UAZkuKmA8X/AZLNuVg0WzU39e
	 +auEQmltedBnsWyoV5y12EkXuwIeyjekzDF0HOIGH/4s13ETJzDp1t6ruhjrZzu+j9
	 DiYrtRNVd4CPGz9FZE4bBLwp5fKpTGO2ns/Xk3EvnlyPgEygG2u0E8Mnd+U4F5VbFg
	 zWWJnBkyq5Njg==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Andrew Stellman <bugs@stellman-greene.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Scott Mayhew <smayhew@redhat.com>
Subject: Re: [PATCH] NFSD: Keep the server scope when changing the thread count
Date: Wed, 16 Dec 2026 13:36:07 -0500
Message-ID: <179744615481.29748.3734074483204363267.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216151858.83967-1-bugs@stellman-greene.com>
References: <20261216151858.83967-1-bugs@stellman-greene.com>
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

On Wed, 16 Dec 2026 10:18:58 -0500, Andrew Stellman wrote:
> nfsd_svc() copies the caller's UTS nodename into nn->nfsd_name on every
> call. A write to /proc/fs/nfsd/threads from a different UTS namespace
> than the one that started the server replaces its scope when it resizes
> the server, and EXCHANGE_ID then returns the writer's host name as
> server_scope and so_major_id. Copy the name only when a scope is passed
> or no threads are running, so a thread-count change on a running server
> keeps its scope.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Keep the server scope when changing the thread count
      commit: 7909c427915416e8863c115528cb58f77515835c

--
Chuck Lever <cel@kernel.org>
