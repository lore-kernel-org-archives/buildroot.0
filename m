Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE412606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 06:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tB/pqblp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=n15mX/Yx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1E6F40323;
	Wed,  9 Dec 2026 06:44:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UrN1-9y7Qyb8; Wed,  9 Dec 2026 06:44:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DB800404FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796798690;
	b=pGNYI9atgzQNXzGqdxxyA444pl8k6O5JGVpgTUfgQiYgxBSHp65E/qis8NfDbd1aMCst
	 vbUiW3Wl9c9C2VzjdjI0aGF4beWJhF0qkrkBw/VspGl+b27fxldeE/ZmpwYgt6/YZy+3/
	 XhJvT24sFbBIvsNNNOpauQ3g6O1gnDtzCkeUxrbkauiwX3SgoqlX1jnScfD5DY6S85waa
	 sh1GkY5n9opeZ1VmjRdegUP9goAVOPsikFzfO5ZiVhH0wVpkAb/HZ6mxnrbL9taaCIQCh
	 FYOFSjs6wrl3jxxH5lxfOz7AkKdduX9Cba2SLCUUU2r5NcAhu79Pzui0uBhH8+jH+3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796798690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ugheL2a2UkcGhlEMQhD/K7J3Dxp5vSjpvR7G20Pmwfs=;
	b=A3FbZCiGZSPDnMz/gQWBFZR4Q6l060axhoDN+DGQ5BZqH5TSqIi0qL111GldxVY6HT21
	 gw1ql/CeN4o8C1Y6/P6HLS9ZcXVdG1PxbISjHmen17oFcYJ5riuIA0gKl/+VANmhvQD4W
	 qBPWuEUmIL7vmKfY3pO3fiifoKkueiga4/XMR6eEmis/Xu2qANSDjBCvdJNpa0xR9hTgL
	 C4BPb0Xrx7ngHiy8GYdsh77tjaHyGTl/ky+t+bHXMS9wQ48KRdQ6bW54pol10mKUBwdnM
	 h/INAo6Th0KdgfJiP89S6kA/sq8ROMOd/0CJkKn+ozFM8nFu6Cszt6yY2BFILBgXcSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796798689;
	bh=ugheL2a2UkcGhlEMQhD/K7J3Dxp5vSjpvR7G20Pmwfs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tB/pqblppXysJShXN1AHfIfqa8RVePPhaTXoY/reuSxNJUafJB2x4zsKyq1GgO3zK
	 hbLg9Po8aht9NE9LMduNidHMoDbATP8qX8Ecg0IbGH+E3/W66dTpZnTG/SaFnJ0mj7
	 yWnnomks+icN6+xmcYR6pcCnipyn7zkdLrnr0JkJsTh7PnmY7XTKZmQ//g1WVNKyzg
	 vFjia4DzkdtQlVYMN3KiP+NEpNboa6u2m5V/kECeROLStOYED5WWpmUvBsiAuApB6Z
	 QxlZTjctrPfKfizjjb84SDXTv+cXqn291k2dPwIoekRoBhKGJ9YZ4vOEKIi6hDHu2x
	 +UyWO7uAwzHWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB800404FF;
	Wed,  9 Dec 2026 06:44:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D95095F
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:44:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F5DB80C81
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:44:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K2P7YUW4M_pe for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 06:44:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F92780C7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=n15mX/Yx
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F92780C7B
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796798684;
 bh=dr44kFbE/TrZ6if1TzsF54RLP6MDOHnXFDXpxngKdEI=;
 h=From:To:Subject:Date:From;
 b=n15mX/YxBL+xpOuBnCUbpEAkwqA7y17HJF/iKi8pD3nM8dJjtEuUqXaobPRok3kG7
 BJ1p3fqqZ8v/pGrIj12kETuj3DXBV9CAUlNc3PX1z7MYUbQGy4vgUXBEiLINU4IZy0
 8ihArAkN5rETspzRTklzvztQheeT5s/2fD/oh1t25mCQeAfH4o7R6aae3KlMwWqwa4
 aQrwXEomnFyg3BMO6eFYT9DtKVfJWkkj+Heyqd5YYwEkzSij/71e8uP/F36u8nRKxq
 nxikLwOO+rG3aRSfhnh/gm5IaV6ATG792/eY8iuk9Wo2ZMBQH3hyPibJdODAMxtAdF
 Q4irj7lrO/CwA==
X-KAS-Sym: v3:f51bdf72230551df:CKdKPk+MRhofm102B9PBN/o6GFG/B8/mRZuXBYP+vtxsx
 tXwM2153I3SqRspQ/WerfwIh9pPwQ9k1xt9oULiLHU0f+P350HZcJCzpYk2s8ZDd4DV44S2Ukd3
 mE1OyMR4SRyg8EBye0Nxuai7dglCWPgZs8aoRHtRt4PkHPyYwYBW0xt3PlDlJF9Py+uyE5j6rc2
 m6lxYF+1MQe2GFsM/Ni5mnsfqus4voPmKiR93+RuSDHY1d9+3waYNuDu4hotZMjw0uVd/B7DdXw
 wP/lPZPBhV5yBuvPRnkf47nxZq/Ph47vECpzsHH2xEKtgm3l74ZYdVip0UmjwvhvZoaE+STA==:
 zm3UGQonNa9IeX1ldBHwgfeX9CQD8GrCfrYfIq9SIFldYQTwjVhwKGr3cKpT4/lAi+q0rppKJpA
 GQHpVwWtsfI8Uq5bodrulpfVz18duhnOdEBEEKY2Sq7i/Q5xGdhwiwZ6w3vqpsAQvpQN8++vTIC
 DOthu5e1dmcNFk9KX9SO1UDoWh41qUMN7zH+Bn40l56Gq6hlSimgUiNkEq/728Lvd44Dg9VFzUr
 MzwhdKpI8eSBv42zsShN2da04w5aIFLYyeL77fBxUCS+I032LaWFqpVZ3LACVC2OF9E1HvCpz+w
 SqCYYUKVMBlGXGI6L+t3WTUNU1Nt/lKvk2ZP1ln9ju5vl3wDAmMUlsaZ8nI/l/r+xugmuvaQDxT
 P+zW20yCQfxHXazc4SUn6zLS++fgKyi6lfgQVkF9GYooD4tTjyLwnRd2iQ59+MHI0h7FFxP9v0H
 w3v8EaCX25RE9LHJtprGogztC8QR9uyiXLFU/vo7xkTjZbetytRG9uFqA8jgmzWkYbnCRX+z4gh
 dDoWnfw0ph2+Uq4QXh8vg4zcGMWXWEXZYZRYckx+r1sXDyCXQ6/ftYe6MbTK8Skxcff1v0yVwtr
 sfw=
Received: from fli4l.lan.fli4l (p54a1b917.dip0.t-ipconnect.de [84.161.185.23])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id D9CB2A4C5C33
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 07:44:44 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55036)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbBPw-000000005Pq-2imW
 for buildroot@buildroot.org; Wed, 09 Dec 2026 07:44:44 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 07:44:44 +0100
Message-ID: <20261209064444.206118-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] DEVELOPERS: remove Bernd Kuhls from eudev
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 DEVELOPERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/DEVELOPERS b/DEVELOPERS
index b1495ac737..fb506eb8ec 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -394,7 +394,6 @@ F:	package/dovecot/
 F:	package/dovecot-pigeonhole/
 F:	package/dtv-scan-tables/
 F:	package/ethtool/
-F:	package/eudev/
 F:	package/exim/
 F:	package/fetchmail/
 F:	package/ffmpeg/
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
