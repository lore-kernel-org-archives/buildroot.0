Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED558606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nfrQ6NEj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3qvqJfb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE29C60853;
	Tue,  1 Dec 2026 02:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YNP8McsOiWAX; Tue,  1 Dec 2026 02:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 004ED60E0B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090583;
	b=QuyfGe3jbnC/ReOmHF0JWqoLZ46Bz/vB0VsibVzkkh1D7tCqzcjawf+6h4jIi23eTsgZ
	 QPFLXM4K6Xkx05Jl2/m50N/AFxf6LkyXs0FAHPYIB4jmUgw3G37PCz13mrHPxYvHp8/UU
	 +3Y3xPJTjDTHx6ee0NYLuhwponRKbqwakfvE58WeROKSXNK5C8jgATmzuUMWv8WBWy8fz
	 prMp/JvZafVWmavA6kyI7nsmD+fcsv3zSUbgXFbXyOTMevT1a6QxN9TA0o97723EZ+LiD
	 D/K7CYRENVEm3D8tfo7eoud0O8gfH7HEqXDLxFV4igxBC/zYYS1C1vXxcMWjUQggb5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DXXuB1vPKZ2qBRMooncleiU9E+KwXJDC9k4jhEymfd4=;
	b=jz8ZzjzBgiMuBXX2aNvWVxpGJ5SnGNwPZmTjvBrIQUKiSR6w0YnaUrCjuFkuioGazp6W
	 iPkJk1c7v8mhU9lCDh3fVN6aRIJrfJUJWith3sfN0C13xCxzi1O43ihpeGlc0OarPe70n
	 3AwIlgqjXJL6FWcBMI+GQDwc3ZsLBp51HSlK4Iorq8JFLeo/C5enND/RgVG3xff6ktxCH
	 xDrZqoxpl8q+WL+NEKsiFcL42RUBRNvUNFMuF1E8zdgEmKTQRe3TqpmK5aaotogrtIU9d
	 GMAkTnJc4H+LlVzYPZ7ZpbHXPBfsXgSMIzxyHLUlQhfvut1vF3DM0hxmSFBCHEoJNFw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090583;
	bh=DXXuB1vPKZ2qBRMooncleiU9E+KwXJDC9k4jhEymfd4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=nfrQ6NEj/im2P4bvl3Kzhjm8URWJCB7HyisimbcY0ApkhwcNPu0NLvNbegYI658Cc
	 8hyhmj2LoFLQQ3sKwNF0xLXCIdL10uuSDsR6P+ByQsh2eQweBaYLvH/wUQkfLjSUyy
	 9n9ZRsQ1c1xqkkMeLVb8Q63j5tArfhb/Vw8bXtIbasFPruBrPdQ+X/cmoGhXjtUrR9
	 6AVzlZnKzwVo6nMwDTFQsNKAh938cvhI/7+P87FGnMj6G8WV87jZKk2kUhNcrx7ZP1
	 hCOyv3Cs91uFl2mjkHy3FxHjlWsxdGsciJu8T9ZUbUOzyZQ2CNg6MvyPXrm+Aus6ax
	 hW4NXUnVEP3+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 004ED60E0B;
	Tue,  1 Dec 2026 02:03:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FB41325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 619C7810C1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OKawCauo4k7f for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A8F980FD8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s3qvqJfb
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6A8F980FD8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:53 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-70b875f6f13so8501721eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090573; x=1796695373; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ueMG8abMaiTx4AqvDUi8JnpycoLtuDGNPVIHgLu+GdQ=;
 b=s3qvqJfbfxJN6puJGx7WHFMvJuuXATdkUZ27slNKXpoPe58GLU7TUI4s1yYvIIljpJ
 1bd9UiULqVepzDIbh+h/PCgQTdrRG7ylw4TgHu+sz9PMM3DhOS2aWrxmqCn6VT9bSR7+
 byqipRRxWvbvV6RPrgm1lFsuzVP7JnwrC56PnkFIhGn74a3HSb6bTSsJg/J0UQNmMEof
 BNFJzF6paMUNR0HEfJh8loPlYdfDM1vMvvIcf+uAQfc1U2yOSYiq6OTDhhdY3JVq+Re5
 p7mVjNsv9YXSaOMe+sSFuYaZkJJEsknglziQt0GJWR84EQw5sZK4c7cozxJi2d2iBKe4
 Z18g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090573; x=1796695373;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ueMG8abMaiTx4AqvDUi8JnpycoLtuDGNPVIHgLu+GdQ=;
 b=AP8UdiZ/54SQ1T2S7P0wTIK5KO9iLGI67EW6PGj5ejN1PyrTZlHpZ+vxqDFIXN78M8
 8P3KC25tlaYCeGWiI6IrAUg1H3m/KmJOTzdDZE24pdI0V4/aYoVQTk8iqXg7v635ifw8
 /AQ78/Cvo6TPbPbXoTz1rcT7ce4hfbG0az75d8wwuBQLuZZqSNd+jREBkhe/obnMOvfW
 ivquCZd7WBn9/x/5S46egJMTKbIABD/nrtCgnbORz5tEVBRSppkQepe3VqVJO/N/3LEC
 tVP4ZD2Kuu4Ap5/XMRlsiM4PNnmh7v2Rkabj8tfRj2BPVv2ZszfFZsPDYt3xv7Y55AFD
 mcgg==
X-Gm-Message-State: APuU4Z/eLVa1J7uaqCAmE7AN1cLVUzSFzEA/UK7Ix8SZSpk6X0Lb+THp
 sEazJPcMQI97vUjbF3+X2YilwoHnRoLguLLPiFqrVTyW42JGq/fM8gkPrUelGT5MFZY=
X-Gm-Gg: AZFdTZdTEYo9jmaiTaG+kFA9WlXZ3zwIA+onesWlGExwCSaG7/FhNeQ6lG3rC87MdCc
 OwFnlfe8m6MmAQ+D3T1e/tNKCkBXtXrkB9tpM6GGkw996Y6oqEbRouAChz9aG3xv2sbgXZdc9M/
 GydPRl0/WPgwMzxSBYDwfXd6qw2BdECxq0qIao5qlYOKDLnXUk5REjqIaUgrJfnFhTZNoTNW1G0
 TPIoh0/5kT7vU9JwINnYGHQq0WFfDwcqGpwwLMfGEiDtNbuNoSIVqSRwuswGCYM5HRnG4kn5NBF
 VVn2P09l+gUW8t0REuIfUZL6U4M/8lZQkTQ4VHUToZg1yA4xhlGwFlStj2QKpa3042G5q72H0Va
 HCf7Oqxy0r911wF03RwRlOBTAQJmS3je0ZjMVbkh8AATnzy4Yf6WrAToxqRu73Imcm504sNNEVd
 +oRtumZA6R2NXcnTy+AIKmP66Y26pQHK2a2cz97f3VQPNVM8Bmswq+/D7aB+rxvPixp1oj3c54l
 33GAKA+J8Gygs8AFR3JfeSc4/5CaRgkrOlipRKSXZ58lSEIbwpzzggJTag8Gv1BqJTyukpPA3K8
 Do6JfDgGIVxqE8teEvlnGoOaGSIUClUNxx7VkiCLNiwKoygbO3xjIHOg3kQAAGEI7inG+QQRxdC
 7NUOiBrl3yk2dhIt0vGfXumbKeYZc5oZGLCnF42XHJs6TMYmwOMRb52P7YbCjmPJ2b/Y47LzkyM
 HQiSmTRwQZxuyqgoZBauxOFbBICVdKpn2dZw7NfvTv/IiczpeFS3VIWBd0+zcTtw==
X-Received: by 2002:a05:6820:839c:b0:719:204c:fae2 with SMTP id
 006d021491bc7-71b394d873bmr24159982eaf.28.1796090572858; 
 Mon, 30 Nov 2026 18:02:52 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:23 -0700
Message-ID: <20261201020116.1873731-58-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-zeroconf: bump to version 0.154.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-zeroconf/python-zeroconf.hash | 4 ++--
 package/python-zeroconf/python-zeroconf.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-zeroconf/python-zeroconf.hash b/package/python-zeroconf/python-zeroconf.hash
index 5c8c545c8b..55ce07406b 100644
--- a/package/python-zeroconf/python-zeroconf.hash
+++ b/package/python-zeroconf/python-zeroconf.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/zeroconf/json
-md5  c0c51f9944cd79c016da81daf3e14ca7  zeroconf-0.153.0.tar.gz
-sha256  28bd0baa208f4ea481a386e9eefdd3a65663fada34233432301a0c221d741d1d  zeroconf-0.153.0.tar.gz
+md5  b98c312465addbd8a25c23138a41b52c  zeroconf-0.154.0.tar.gz
+sha256  830315497af9bbd75924c2218cd3b64f0bde0e808ee316aabb5d9288836c0c43  zeroconf-0.154.0.tar.gz
 # Locally computed sha256 checksums
 sha256  73b9e1d4dc992630bbc22b4519f437020446bc8e913d0ad81a3292a79275a251  COPYING
diff --git a/package/python-zeroconf/python-zeroconf.mk b/package/python-zeroconf/python-zeroconf.mk
index 5358810467..e1280036e0 100644
--- a/package/python-zeroconf/python-zeroconf.mk
+++ b/package/python-zeroconf/python-zeroconf.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ZEROCONF_VERSION = 0.153.0
+PYTHON_ZEROCONF_VERSION = 0.154.0
 PYTHON_ZEROCONF_SOURCE = zeroconf-$(PYTHON_ZEROCONF_VERSION).tar.gz
-PYTHON_ZEROCONF_SITE = https://files.pythonhosted.org/packages/c2/ad/e321ee148e871fdb257e9fd5840748d06a72db132815ecb47d42d13b1a3a
+PYTHON_ZEROCONF_SITE = https://files.pythonhosted.org/packages/d6/dd/b1eb6a87dc0376289fb78c13231c4702797da49dd0da062c5d46a4cff865
 PYTHON_ZEROCONF_SETUP_TYPE = poetry
 PYTHON_ZEROCONF_LICENSE = LGPL-2.1+
 PYTHON_ZEROCONF_LICENSE_FILES = COPYING
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
