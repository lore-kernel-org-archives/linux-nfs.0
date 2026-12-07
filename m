Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666081;
	b=vXLqgHfVxSO00KyELm8ekVA6SyPLPCgetZaYigAEPTeAEykwl/tevzr45NeyFaYNslvZ
	 YQnwT6feY/JzxYN1nnNzLEFsIhfaiGdhL414Sgp6rr2D8eY64tGLMVOUdfZzS0sSN85Pz
	 J5lkBmCS16utAPPJN2zKVmUqlapQWsXLuPCfD7wO/qtFb30isx6rMVzilnzBzD7Pz0bDi
	 jIRqCloVQ3OQzmgGs021Kqzz/UZ9LjsJHGtf8Mwq7VPczmIoLpi4Qr77nWgY3lJ8vQpIF
	 wAknzABf3RGFY48NnjgByjPtniN9egTT6hVz8qG6roWJM4n2oA2ss6x+HH4TJx3OAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666081;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YBb+kzdntc4NcJoiDaahPnPIOaLdN/ivgFE10Y2E41Q=;
	b=SJRmfcN3S4K9TNayrl+6rdDUVxZfavvCoiJWVke+2DJI2xDsB+EWomA5pRmvGJ5xHoMe
	 7ICnayCEsZDdDA4Ngy0Ca6VOn3WIkb9Fu6yy5HWuzVwdLwglBDzIQ1TS0hKjtcnf460nI
	 F+t9VZt7kZJCn5iV3xXHN7Bm9EK5NPnCsCwKsA+0+EgJM6lMnbZVFnM5jIbZnHnRc67dd
	 rWPzVfEydx264vZZCE11ml+JzT4IXtcG31dUpcyym1yBjDdEu8skwKPlVaEvy6agHbuDn
	 fuFcariozUr+jX6E0GSzqauyifXAtNzk2LXRS7jJDFCUmUvUit/GBtADdpnzLrbJlCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arbw6XkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C862606A31D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 17:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arbw6XkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF1B31F0093B;
	Mon,  7 Dec 2026 17:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666081;
	bh=YBb+kzdntc4NcJoiDaahPnPIOaLdN/ivgFE10Y2E41Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=arbw6XkX+P3ZbGr7oyOJ6g8jZrhzulekksko9RvjJR0sVspnj/tb3ZTzmuQ1wU/l7
	 53eFW5V3LeXiMjyPhnb1Z2aRv1wU+7Aar5cx+7BB/jiIM2vmDHTylJQ3ZviSJzabNP
	 qXaRNFQPV3cUbqbPndq2jdOmskGYiDwjySVC95cuaClcRgJaaRkAJ9FmCgsVrkaUWw
	 bE2gPwJYMJUiEpOK1hFT2smZKkxgqkDaKwlZ9tRT5RAsY4lckDH2r88f0LxeO1Fuop
	 vghBl/OGXNxkvk8jKGbEPGsetPDj5Ewh6tBXgVfW64lXPsk3hcLOBYoAQQE8QpXAYi
	 m+5wy2ikISt6A==
Message-ID: <e898621eb478d7802de9c539d0ec55d9e35a7e11.camel@kernel.org>
Subject: Re: [PATCH v3] pynfs: report xattrs as unsupported instead of
 failures if the server doesn't support them
From: Jeff Layton <jlayton@kernel.org>
To: Scott Mayhew <smayhew@redhat.com>, calum.mackay@cdmnet.org,
 cel@kernel.org
Cc: linux-nfs@vger.kernel.org
Date: Mon, 07 Dec 2026 12:54:38 -0500
In-Reply-To: <20261207175219.642733-1-smayhew@redhat.com>
References: <a4130167-7338-44a8-9680-a0c0e8965c3c@slotpi15m67>
	 <20261207175219.642733-1-smayhew@redhat.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 12:52 -0500, Scott Mayhew wrote:
> Extended attributes are an optional feature, so a server not supporting
> them shouldn't be treated as a hard failure.
>=20
> Signed-off-by: Scott Mayhew <smayhew@redhat.com>
> ---
> v3: read the value of xattr_support instead of just checking that it's
> advertised, and probe sess.c.homedir instead of the root filehandle
>=20
> v2: add a helper to check for xattr support and call that in the
> beginning of each test instead of checking for NFS4ERR_NOTSUPP after
> each compound
>=20
>  nfs4.1/server41tests/st_xattr.py | 43 ++++++++++++++++++++++----------
>  1 file changed, 30 insertions(+), 13 deletions(-)
>=20
> diff --git a/nfs4.1/server41tests/st_xattr.py b/nfs4.1/server41tests/st_x=
attr.py
> index f67df95..98cec8d 100644
> --- a/nfs4.1/server41tests/st_xattr.py
> +++ b/nfs4.1/server41tests/st_xattr.py
> @@ -1,7 +1,7 @@
>  from .st_create_session import create_session
>  from xdrdef.nfs4_const import *
> =20
> -from .environment import check, fail, create_file, open_file, close_file
> +from .environment import check, fail, use_obj, create_file, open_file, c=
lose_file
>  from .environment import open_create_file_op, do_getattrdict
>  from xdrdef.nfs4_type import open_owner4, openflag4, createhow4, open_cl=
aim4
>  from xdrdef.nfs4_type import creatverfattr, fattr4, stateid4, locker4, l=
ock_owner4
> @@ -12,15 +12,9 @@ import threading
> =20
>  current_stateid =3D stateid4(1, b'\0' * 12)
> =20
> -def testGetXattrAttribute(t, env):
> -    """Server with xattr support MUST support.
> -
> -    FLAGS: xattr all
> -    CODE: XATT1
> -    VERS: 2-
> -    """
> -    sess =3D env.c1.new_client_session(env.testname(t))
> -    res =3D sess.compound([op.putrootfh(), op.getattr(1 << FATTR4_SUPPOR=
TED_ATTRS|1 <<FATTR4_XATTR_SUPPORT)])
> +def _probeXattrSupport(t, sess):
> +    res =3D sess.compound(use_obj(sess.c.homedir) +
> +                        [op.getattr(1 << FATTR4_SUPPORTED_ATTRS|1 <<FATT=
R4_XATTR_SUPPORT)])
>      check(res)
> =20
>      if FATTR4_SUPPORTED_ATTRS not in res.resarray[-1].obj_attributes:
> @@ -28,11 +22,24 @@ def testGetXattrAttribute(t, env):
> =20
>      bitmask =3D res.resarray[-1].obj_attributes[FATTR4_SUPPORTED_ATTRS]
>      if bitmask & (1 << FATTR4_XATTR_SUPPORT) =3D=3D 0:
> -        fail("xattr_support is not included in the set of supported attr=
ibutes")
> +        t.fail_support("xattr_support is not included in the set of supp=
orted attributes")
> +
> +    attrs =3D res.resarray[-1].obj_attributes
> +    if FATTR4_XATTR_SUPPORT not in attrs:
> +        fail("Server didn't return the xattr_support attribute")
> =20
> -    if FATTR4_XATTR_SUPPORT not in res.resarray[-1].obj_attributes:
> -        fail("Server doesn't support extended attributes")
> +    if not attrs[FATTR4_XATTR_SUPPORT]:
> +        t.fail_support("xattr_support is false for the test directory")
> =20
> +def testGetXattrAttribute(t, env):
> +    """Server with xattr support MUST support.
> +
> +    FLAGS: xattr all
> +    CODE: XATT1
> +    VERS: 2-
> +    """
> +    sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
> =20
>  def testGetMissingAttr(t, env):
>      """Server MUST return NFS4ERR_NOXATTR if value is missing.
> @@ -42,6 +49,7 @@ def testGetMissingAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -58,6 +66,7 @@ def testCreateNewAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -81,6 +90,7 @@ def testCreateNewIfMissingAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -104,6 +114,7 @@ def testUpdateOfMissingAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -122,6 +133,7 @@ def testExclusiveCreateAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -143,6 +155,7 @@ def testUpdateExistingAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -170,6 +183,7 @@ def testRemoveNonExistingAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -188,6 +202,7 @@ def testRemoveExistingAttr(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -209,6 +224,7 @@ def testListNoAttrs(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)
> @@ -232,6 +248,7 @@ def testListAttrs(t, env):
>      VERS: 2-
>      """
>      sess =3D env.c1.new_client_session(env.testname(t))
> +    _probeXattrSupport(t, sess)
>      open_op =3D open_create_file_op(sess, env.testname(t), open_create=
=3DOPEN4_CREATE)
>      res =3D sess.compound(open_op + [op.close(0, current_stateid)])
>      check(res, NFS4_OK)

Reviewed-by: Jeff Layton <jlayton@kernel.org>
