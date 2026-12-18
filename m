Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608083;
	b=ntgNN3UeHcsrtsGBNaMOrfloJBgZ0BtK+CeTJ+8e+q3XvyTuTIjByVvIy6CbLtYR20cf
	 OsDwj1QviV+mvDXHtovOSDRk/6GhqcCJVuR2BDFzXncGVRU0WX0X827qW65KbSxeE4EtR
	 GYZoEjnRHUU8sv2s9Sot5Q9EViffQSEjGRWWUYoSeOoeFVKVD3DcMDcHY3E0GzoQnWqtR
	 Jp/znw+ujpxdDCexL314o0FIPTvQUJvbQfz3qAzIKQKIkf5uHOVrVG6PH7c02o3Zg2Zew
	 QDQZyJ3rEMN8AlSBTJadBniJdd49aKO7stKEToR9dMrI/uiecQd3rSu57rpzwPLJAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608083;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jhV+C6sLrLbkdC9ms/Giig657MFSxDaTtf7nXkU2u+g=;
	b=zzLoPpOOt9dTJrNu9gFHgLCDwTpTHCkVMWZO1I2G2a6jwPn4/ruwQ3KQPPHY/AK1QAkH
	 ZZJ8u47xn73SkAWJMOzgpD+K+qdlnmM6aQWUJfckWKOL0ift4A78jTtVeXwgnHG2JoXcI
	 tMNJ+QpR7fg/0G2suJrEdgMfMV3xgDQxLN7TYMLj8hqFmi+q1GqjMDDZcT00ZnbjQuen/
	 jvUdb33Patxr40BwVPTx8dBPeKqOtVnwZwm/nqk+xwybLjX8yBg+s2l1btDCJARZbdCml
	 P+SyQJ6ZUJ1lcjsdZyrYMRERBAeLcR6387SqJrPhY/Pxw3wWCxQfUWK1SCeUBEqAc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klpDoQDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3A4606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 15:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klpDoQDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE2A1F000DB;
	Fri, 18 Dec 2026 15:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608082;
	bh=jhV+C6sLrLbkdC9ms/Giig657MFSxDaTtf7nXkU2u+g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=klpDoQDnhiV/RYFtE33TOftTFZKjAw8sttkwbrM4zzhaOrQBX7fCA6iwfSrjwu5Gh
	 GsIMeczb59xXDTZ6+XdqYrP1X//bia1/CCPt8S9MMvw2IboHluAQahBpRcxYKz7cID
	 49et9aYIm87wn1japZoMhzaCLyjvurkmQVTvkQvuptcTWzVdN8pP3j7MOg5MtMcIBS
	 /roZSc3ZRXjKbf0mD/NeATkOUiiF4V1LvLelw8ITnQXwFjnc43tyNftpgXgrpA5b7L
	 oJSKOJ6WEn9lk5l6JU72rJ0pa86VrclUuAio4v1zse4R2tle/8cGm0XWbiGotEeAJG
	 ttjUnOpiZSk4w==
Message-ID: <c28f4fa119517f95c57526517248686f9c524e0d.camel@kernel.org>
Subject: Re: [PATCH v4 1/2] nfsd: return GDD4_UNAVAIL on permission denial
 in nfsd4_get_dir_delegation()
From: Jeff Layton <jlayton@kernel.org>
To: Chuck Lever <cel@kernel.org>, Dominik Maier <dmnk@google.com>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 linux-nfs@vger.kernel.org, 	dmnk+artist@google.com
Date: Fri, 18 Dec 2026 10:34:36 -0500
In-Reply-To: <b986866e-c3f2-4766-ba77-1f73c9897cf8@slotpi15m67>
References: <20261216135204.22245-1-dmnk@google.com>
	 <20261216135204.22245-2-dmnk@google.com>
	 <b986866e-c3f2-4766-ba77-1f73c9897cf8@slotpi15m67>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 11:25 -0500, Chuck Lever wrote:
> On Wed, Dec 16, 2026, Dominik Maier wrote:
> > +out_unavail:
> >  =09/*
> >  =09 * RFC 8881, section 18.39.3 says:
> >  =09 *
> >  =09 * "The server may refuse to grant the delegation. In that case, th=
e
> >  =09 *  server will return NFS4ERR_DIRDELEG_UNAVAIL."
> >  =09 *
> >  =09 * This is sub-optimal, since it means that the server would need t=
o
> >  =09 * abort compound processing just because the delegation wasn't
> >  =09 * available. RFC8881bis should change this to allow the server to
> >  =09 * return NFS4_OK with a non-fatal status of GDD4_UNAVAIL in this
> >  =09 * situation.
> >  =09 */
>=20
> Dominik, thanks for moving this comment.
>=20
> RFC 8881 18.39.3 describes NFS4_OK with GDD4_UNAVAIL for a client that
> already holds a delegation on the directory, and for a server that
> will signal when a delegation becomes available. Any other refusal is
> NFS4ERR_DIRDELEG_UNAVAIL. NFS4ERR_ACCESS is also a permitted error for
> GET_DIR_DELEGATION, but NFS4ERR_PERM is not.
>=20
> So, after this patch, NFSD takes this exit when the directory open
> fails with nfserr_acces or nfserr_perm, but the comment does not cover
> a permission failure. Since NFSD behavior departs from RFC 8881, I
> would prefer to have clear documentation in the code where NFSD is
> non-conformant, with mention of which client needs the deviation.
>=20
> The Linux NFS client has sent GET_DIR_DELEGATION ahead of GETATTR
> since v6.19. Until commit 515af10044f1 ("NFSv4: retry GETATTR if
> GET_DIR_DELEGATION failed"), the NFS client did not retry the
> GETATTR after NFS4ERR_DIRDELEG_UNAVAIL. So how about:
>=20
> =09/*
> =09 * RFC 8881, Section 18.39.3 specifies NFS4ERR_DIRDELEG_UNAVAIL
> =09 * when a server refuses to grant a directory delegation.
> =09 *
> =09 * NFSD deviates by returning NFS4_OK with GDD4_UNAVAIL, both
> =09 * when a delegation is not available and when the user does
> =09 * not have permission to open the directory. An error status
> =09 * would end the COMPOUND. Linux NFS clients since v6.19 send
> =09 * GET_DIR_DELEGATION ahead of GETATTR, and stat(2) fails on
> =09 * those clients if they do not retry the GETATTR alone.
> =09 */
>=20
> If we agree there are no logic changes needed here, then let's settle
> on the comment text and I can apply that edit when I apply v4 to
> nfsd-testing.
>=20
> Jeff, perhaps this corner case needs some standards attention? I don't
> see that the most recent revision of rfc8881bis has updated this
> language.
>=20

Yes, it sounds like it. Note that we do have this comment. The idea
behind this change is that GDD is an optimization and we don't want to
fail a compound if we can't get the delegation:

        /*                                                                 =
                        =20
         * RFC 8881, section 18.39.3 says:                                 =
                        =20
         *                                                                 =
                        =20
         * "The server may refuse to grant the delegation. In that case, th=
e                       =20
         *  server will return NFS4ERR_DIRDELEG_UNAVAIL."                  =
                        =20
         *                                                                 =
                        =20
         * This is sub-optimal, since it means that the server would need t=
o                       =20
         * abort compound processing just because the delegation wasn't    =
                        =20
         * available. RFC8881bis should change this to allow the server to =
                        =20
         * return NFS4_OK with a non-fatal status of GDD4_UNAVAIL in this  =
                        =20
         * situation.                                                      =
                        =20
         */                                                                =
                        =20

I think this change probably does need to go into RFC8881bis rather
than the v4.2 directory delegations extension doc, since we want this
behavior even when extended delegations aren't being used.
--=20
Jeff Layton <jlayton@kernel.org>
