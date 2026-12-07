Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604166;
	b=HpgNk/k4IHJb7jHxH6AALjFSb5uNMzU0LqvB4nli4SfaGbSPlnHOwiffkaiQnplun3lp
	 0Gzud93ieTFPhsXHZapGsqp2j864oBvpGXTWH9iHebsAc0XuU0adNKHcza4ZJTCQi7RjN
	 53oY1tTa5DqJr+8h9zd1d9haFxFWtyiNFuw0NstYFUb9fe7qIolcXEiDOm/15ol0ycWcw
	 gm9rUZr6kJzty6TVp+/4GWCwxzgkgMaeRqBgjxggZ41imadcMyg5GgWb3OyFYWHhH+R78
	 RnO/Fx/pixrPrNjCkHKPRmDJLMqbxaa06Bs1j71CaeEhkYMQOAqjWstTfjT3sYLXIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604166;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=h2tXI0UlgrUT37RPgBcdm8G3chSyTSLVvZLBbqu9PcE=;
	b=4XsQhYT2JL1VcKzRiJVqhlTINV5WnzFEuEQOGhXFfnt9e6d8AXC0npCQtPYwiFBjfh/D
	 W6H/GY0WCMG6HXAuZ1ZsWV6YOyonfm8C4UaCB0vNyFlsG3UOoeSojRaU0NvAoMkd3SM/U
	 Qc8lsO3gnq7h8D4qmpeTJ3qHCT0ahwfxQmeQO71q+hj2VcueUHbUqqDxIV6rI36n6GFhD
	 AwLMnC9auu5VVn1N5qjJ+BH+R9urlJwcKDB1UXYSgRU0qxqKQhlIixAtoRjfs3Epmxjio
	 S+qN3HDzgMq9Zdhb0Ap2uRVu4eWBnC2CLePjqQRbhLE4FumoNB40+dWfkzkMoOysKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BANzzKOE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78666606A31F
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 00:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BANzzKOE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008A11F00936
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 00:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604166;
	bh=h2tXI0UlgrUT37RPgBcdm8G3chSyTSLVvZLBbqu9PcE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=BANzzKOEBGOmHzZ8v44F1qNb85IJeAF/LWO4LBfzhDyts61uH/HnKttyxGMJI6T/o
	 1IKlh4O2x6zf8U4GJyWnLmi89ubdkLqQEkiPPPPI7RzmxKYzRqcI2wHw9YL4Oo+2No
	 6ZzNRhql4A97qHXmawe/dz2bkZNSV4Y70c4r0p1XQoam9d6M5Fwk4EWDTweY19h3yA
	 xnENozGQGllRdiPwT3Ds+ovLp6NPVoJ54zMbE50v+e9dHcXYV0LyjwcZwdg01SipKJ
	 wFSnemxVMkls8jTL22ZexszPKS38zOQIcZaT2AKNaQEaMIE9ee64RlLpCAMAkVe6ma
	 LVDkNvdK95/Vw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 2FA38F40068;
	Sun,  6 Dec 2026 19:42:45 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sun, 06 Dec 2026 19:42:45 -0500
X-ME-Sender: <xms:BQEWa7-CI4q6FLvaQBFymKAzV7G-053vzRBFmbgdNLrZpLWAQLGnRw>
    <xme:BQEWaygZOb6QnbofyKz1AyNu0LpWa453CSJ9a5_MxSN9Q0A3pK8BJ_mnBEHWNVTVz
    5C5x6gIo2mSkT8BD4RIzffMqw1Tt-neJHiKDgdTquPGScIxK3vZcvtH>
X-ME-Proxy-Cause: dmFkZTGLwrtUd6O6rLbMsEGa/QYblO/MlcwS8nGXP2CTqG+F2TzsiC4ouRNTDsg+yITOhK
    9G/l+AjIkpmY7ogbSsAyHXZBhpDzIp/oL6k9SXqnGcR5kWD8xpZ7GMa3umpbdgFm1lv9D1
    LJx34unbT+F5wVrPx9XIIxfJHwIODr3fIzueWY+K/jVMDKd6C6vo/iGY/WV8bq2j9VDjbE
    0RKxWbAUvTIlQ6SV2+sIe5G+5Nl2Vd+4ZEs+EUgmnzSKs+QL4MKLOX3JmfWzocoT166jb0
    2Yr1fgv1F9KIUl+EjAuXrBCacXp25vVM8v0+CH5CNyIqEb+n3sOIjFfB/TL+Wfd1Xi0/JH
    ElhM17MChE4PffguqjyM/F4myBExpLK7LpWFV8ZfpCeBFktQ8ahlUD+V6cWdVUjRKGrIE2
    eQKV8lgAf1xs+JivZwccN1txC5eRtufN0Wcoinyl+GNy+Ge9KWGJVMEQBloNMrbv4PuMWT
    BpP+T6rBA9NLtiSFP6vJa26Odq5mbdXYiszB7tkA9mTeMr4BcxEwDIvWq5HuJ9B+0ZYpCq
    2c3vxoeqb+qr7A0h6TTb5m/CWfmflavNNBZJyU9dr/TloRHU8KRMuRfffCZL6dSWLVphjw
    80yxbum2t6TGpcnOsUPcNzRviUy8KTL2AdyDYeSIqfJPbjmMaOffUllWrhVg
X-ME-Proxy: <xmx:BQEWa_nN2cyFDPhp6Lby0PR1NWZsq9TJ2iQqi0P6c3BpetGZF5vSyQ>
    <xmx:BQEWawp3dpCKIy8bV2k8ZWUctzWR4xlp3h7vZxYrDfvGO_dZatXvuA>
    <xmx:BQEWawHh3AfrrJr0no8a5zjB92Lg2-4X_R-bg-ObdHkqz66J_x65fA>
    <xmx:BQEWa0wBtWSWxm-qDbiwHnk7cCakral7AI5LdCipnzGvJpMC8ABKxw>
    <xmx:BQEWa9roNiKDT2niQmBl2SDdEW8g9hSrEMvzDdmWjFdeBCUUumCi6xFD>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 0FFD2780070; Sun,  6 Dec 2026 19:42:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Am9paDogBHmg
Date: Sun, 06 Dec 2026 19:42:24 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Scott Mayhew" <smayhew@redhat.com>
Cc: calum.mackay@cdmnet.org, jlayton@kernel.org, linux-nfs@vger.kernel.org
Message-Id: <a4130167-7338-44a8-9680-a0c0e8965c3c@slotpi15m67>
In-Reply-To: <20261206230158.464752-1-smayhew@redhat.com>
References: <20261206230158.464752-1-smayhew@redhat.com>
Subject: Re: [PATCH v2] pynfs: report xattrs as unsupported instead of failures if the
 server doesn't support them
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, Scott Mayhew wrote:
> v2: add a helper to check for xattr support and call that in the
> beginning of each test instead of checking for NFS4ERR_NOTSUPP after
> each compound

Thanks for the speedy reply. Probing once at the top of each test
is cleaner than v1's per-op checks. A server that advertises xattr
support and then returns NFS4ERR_NOTSUPP from SETXATTR now fails,
as it should.


> +def _probeXattrSupport(t, sess):
>      res = sess.compound([op.putrootfh(), op.getattr(1 << FATTR4_SUPPORTED_ATTRS|1 <<FATTR4_XATTR_SUPPORT)])
>      check(res)
[...]
>      if FATTR4_XATTR_SUPPORT not in res.resarray[-1].obj_attributes:
>          fail("Server doesn't support extended attributes")

The probe checks that xattr_support is in supported_attrs, but it
never reads the attribute's value. NFSD always advertises
xattr_support for NFSv4.2 (NFSD4_2_SUPPORTED_ATTRS_WORD2). It
reports the value from xattr_supports_user_prefix(), which is FALSE
when the exported filesystem has no handler for user.* xattrs. On
such an export the probe passes, and the tests still FAIL with
NFS4ERR_NOTSUPP from SETXATTR and GETXATTR. v1 handled that case.

The probe also runs against PUTROOTFH. On NFSD the pseudo-root is
often a different filesystem from the export holding the test
directory, so the probe can report on the wrong filesystem. The
tests create their files under sess.c.homedir, so probe that
directory instead.

Something like this (untested):

def _probeXattrSupport(t, sess):
    res = sess.compound(use_obj(sess.c.homedir) +
                        [op.getattr(1 << FATTR4_SUPPORTED_ATTRS |
                                    1 << FATTR4_XATTR_SUPPORT)])
    check(res)
    attrs = res.resarray[-1].obj_attributes
    ...
    if not attrs[FATTR4_XATTR_SUPPORT]:
        t.fail_support("xattr_support is false for the test directory")

With the value check, XATT1 reports UNSUPPORTED rather than PASS
when xattr_support is FALSE, which I think is what we want.

Can you send a v3 with these changes?


-- 
Chuck Lever
