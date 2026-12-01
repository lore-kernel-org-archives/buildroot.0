Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E706606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q3nZDR9h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkQFAqX1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06654607F3;
	Tue,  1 Dec 2026 02:01:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 84xJe5C9AfJb; Tue,  1 Dec 2026 02:01:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECD0F6083C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090498;
	b=Qe9ADD5ERw5PmOeWB3c7RsZMLQftB8HqUmMn/QZtCaPZ6yR7Ka2+6C2iRY3/1TEt/eOZ
	 Y1LlHB99Ehg0YgTNbGxjTe/wIYZPi+P0oTkvlfB3bp1be9dSTs4EOlb9Q4OLrWzmP3BLM
	 K810IreZAgFT/4lZ5g2B3WAx8fn2+P+ff1YsvM2pgMX6CBDPdNVvQ2Jlrsb5I+uX9vmEg
	 A5/t4ekYtCxvgaE2tIjczuwRwsAnrVAdXAvOJyN7lXCawi3GDYL4wOJnKKvIUvWe63WLc
	 tdw47AADqkbkqWAIMY6ea9mziFyKclj29TCI1Wp6FxbkX7pL6dlIMGRgx6p9n7u96Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q62bZ/rI3rMj9pEiUSu7ElIMrRmAOhKUvtjBJsaa7x4=;
	b=DTNR6ikOtWlaFLqTOiO6HOTWPhgiG7HniqywDVS51n93QaJD3df9wCGVcXGl3V09T9dS
	 fJS218PIuay29osxI3fvV4maiL757yTQRKm/Tyv7L7cUBgu/dTmGcQatm9yhvK6I1coIn
	 B9NRLx+rLsuNFR9A1KLQJwsZHb17yT85snYdkxqnJ1t5HtdMsl8XBHG+nBDwZKmT4Ez4D
	 E+mj7gmTRla1w6O2AmN2P6CzWkmD6KKhcyM5c/8ap5/sJ47XWawGtPNyqbU6lSzdpA9Wl
	 aUGOkF5YH9fIAcJGIYadC574ZRTm2AxeG95kq9IuBZ9FPwsxGb2JSNk3BgeTrH5GbSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090498;
	bh=Q62bZ/rI3rMj9pEiUSu7ElIMrRmAOhKUvtjBJsaa7x4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Q3nZDR9hkeuorrY9qgSxbHegsEpF1H05XN1UIxS15nN/pq/OYE0pLB1vidO9K7zfM
	 bp5DGgJcTmUO6OCjLNFntVQTbGSBGXAS49o1FJ5sH1BYZqzViqlGRTFw6ML+oDTCv9
	 SWohPGmneYRYNxOiIlytFK0enFGhIzOez7dck+XRkXaoU8HN7BOwY/Liq8EGo+0tcn
	 VX/yOnp0G7lC1OpBMfTgYDTOoYhzLZPGbJPBWvQdFGP+z8haf05/SwW8r/X4oBC/0y
	 lfOn+FpIzsf0eVJ+7NDCOnfFw7+sVWQVWdPuOLxZgrjR5v2pNOdrsYR6NfhRlh3yRQ
	 a5n0q93ygbvcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECD0F6083C;
	Tue,  1 Dec 2026 02:01:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 167AD285B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ECE9F80F89
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0fWgji04eahY for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1795980E1A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UkQFAqX1
Received: from mail-oi1-x232.google.com (mail-oi1-x232.google.com
 [IPv6:2607:f8b0:4864:20::232])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1795980E1A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:33 +0000 (UTC)
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-57ed36fe509so656200b6e.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090493; x=1796695293; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cbBQswTT4V0KV0gRhUvvxS5wMl4oaDVo56L6qCZ2PBI=;
 b=UkQFAqX1gxkQoenXJqAqfwa+b1hFpdC6CnfQjyUX0yWfCnOs8dmEunmMVsQCngc5my
 uSsfZfZ+VsoEJ4Eh6WWk/FugiPyC1d+Rn0CEJ/9itegp+60l4Dx/DJcsgSwQYiGdwFo6
 3+PJn4AovI5NMh6fmjhzau2DIBMVcp8vZf/gLg07hzA6ifZKua4JoxlZkE2IbM+Qi3c6
 H24B8TWLyXj3tq7qr/0ULUIdeRinjvftpSDj+y1/YyiTwADO4kYRr9kFOoPgp1CRYEbO
 63cs9OhyjRTmg0C7GcCe4KADMdhik2b0v7N9ca2yoQLWPjXsdixU4VbqSW4xMJ0NcPVl
 BHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090493; x=1796695293;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cbBQswTT4V0KV0gRhUvvxS5wMl4oaDVo56L6qCZ2PBI=;
 b=BlfEb0+j+9aP+iiTaVpunpV9ZBSLAy4MXZFHyg0Or3xT9g624wcJEUdFAHGgBGTboG
 Cf8/3S2ZcITIXrtxymYv1khy4hN7aunvCViTXaYKJuhkvRjlhBd7mdOjjgiwZPGLri1M
 MNBHNzsFOdD4u+5h21DptxPAawHQINIwp3tmKzihpzCTge20jL58bmFQMxS9AiLEuxn8
 S96TBYyoc0AEO4rKoLrCTxBupuNTEgdvzsSneIe9pz9RlutRaTsowPybDoCg8BH69QZw
 DOGVt70AY4EJJOQgVVzNCfjoMfe+aX7F0pu+4LE1I522nZTCjX7s6HTkb5zbV7M/1q6P
 7kpQ==
X-Gm-Message-State: APuU4Z+3r2NcZp8bXPICfoigl2bqVBxVJYnTolQK410Gg6WxG0EmRPM1
 4jY//+FFRY52XQOaiG2bsHOleapP7Fafm2fPP1de9zGcS8d1XYPtEHCbooOFpDb+
X-Gm-Gg: AZFdTZfzUDtKVhBkS33QWxZcnHndmHoiJuEHIuzeo8H74sScSI8UskG/555Y36fpeJg
 jf3o149URlTKKigx1aF9wgvjq7RQu+7XQroh5YortssLhT89qDXOo4kGA1mfkes6oY250XTROdF
 A59AH1Vpo5gThpsdNY7VIuwuPp/XRk0mD1PuhHsdHaFxS6pCt/u2Lo6q5wiURttxcwWYWPu6Q7B
 EQnUyvsrmjVz97ORZQPWFoawcO1vSYcbSGR+pe1F86TbFSK8iiORJ17xGQ18wED6Kv9R+8JTbAj
 dxjcwRrgHWApYKLLKgKrTCQd+4GYfiWzccTvR6C4zm7hzJZEM/Jtu3zR2TEXzRiawPtPhP52KGb
 UemfCdpVRa1aKM1t2HFyDCJBrnV54hmwXEoiQigAql+z54TWyyjmuuTcjyKTfPX+Hjxuhf7kmMl
 TqXEq3kHmVUjV2iyADh2rf3umpt1XR+vprzm3QB0syMBnzz7d5oUoIdUdILKjmA5BEi6M8GbZ9u
 eCK3IojSHsOsvp8kydRInwEj1e9Vn6idFg9K5SdphdWznifYUZmVRIQ2OJfAUEvu9FV4yjqfN8N
 FpOF98Gf0JoXRxRcda+K0Os6HGtrg05cnUlOeNRiE9DIDeKitRogod7k7gVvIpOBovWWBOnnUME
 EFt7sCTZ8FffCE917toVBXAuo19PYsW3hF9Tj8NU7Vga5g3l08j/HXByO5LPBen5AGlAduJzqoa
 8F656gEFtA43WekpXn91TYG12At76MWQ3ie6JcuZayg84tzS/sri9V87QjuaMNVsCuoLqlZ3vh0
 tzm
X-Received: by 2002:a05:6808:152b:b0:53c:156b:a16d with SMTP id
 5614622812f47-57a0a70b0d0mr37567672b6e.56.1796090492698; 
 Mon, 30 Nov 2026 18:01:32 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:35 -0700
Message-ID: <20261201020116.1873731-10-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cbor2: security bump to version
 6.3.0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix crashes when handling cyclic CBOR tags.

https://github.com/agronholm/cbor2/security/advisories/GHSA-6rgc-8hxm-rj7p
https://github.com/agronholm/cbor2/security/advisories/GHSA-ffh5-vwcq-7ccw

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-cbor2/python-cbor2.hash | 2 +-
 package/python-cbor2/python-cbor2.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/python-cbor2/python-cbor2.hash b/package/python-cbor2/python-cbor2.hash
index 963b44b6f1..e093ab410a 100644
--- a/package/python-cbor2/python-cbor2.hash
+++ b/package/python-cbor2/python-cbor2.hash
@@ -1,4 +1,4 @@
 # Locally calculated after vendoring
-sha256  7b1ae9426ff8a39baa881e9eb54211568f24aa205c861d8ba7e5e93c0c058047  python-cbor2-6.2.0.post2-cargo6.tar.gz
+sha256  5aa830869b5c3030e278956fa0326651363ff525d5b2c5bf34c1f3f6ed71f0f6  python-cbor2-6.3.0-cargo6.tar.gz
 # Locally computed sha256 checksums
 sha256  a6afd126d8f545a15166a22f25fadff4b9fb4978bbdd17e97d97d950b66d2fef  LICENSE.txt
diff --git a/package/python-cbor2/python-cbor2.mk b/package/python-cbor2/python-cbor2.mk
index 845c062e15..624ba2218e 100644
--- a/package/python-cbor2/python-cbor2.mk
+++ b/package/python-cbor2/python-cbor2.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CBOR2_VERSION = 6.2.0.post2
+PYTHON_CBOR2_VERSION = 6.3.0
 PYTHON_CBOR2_SOURCE_PYPI = cbor2-$(PYTHON_CBOR2_VERSION).tar.gz
-PYTHON_CBOR2_SITE_PYPI = https://files.pythonhosted.org/packages/cd/eb/e2ef5f241f15131babf4854032953b97c88b2c2700d7712a0ba8f57cbe81
+PYTHON_CBOR2_SITE_PYPI = https://files.pythonhosted.org/packages/df/61/be007e3421969a4a318b486e4eaf4205872bbc1baf063ea7e679f74015cf
 PYTHON_CBOR2_SITE = $(PYTHON_CBOR2_SITE_PYPI)/$(PYTHON_CBOR2_SOURCE_PYPI)?buildroot-path=filename
 PYTHON_CBOR2_SETUP_TYPE = setuptools-rust
 PYTHON_CBOR2_CARGO_MANIFEST_PATH = rust/Cargo.toml
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
