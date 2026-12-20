Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE7D606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 18:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UPnyMbJU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8878E80F2D;
	Sun, 20 Dec 2026 18:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 63QkgmaHFmP7; Sun, 20 Dec 2026 18:06:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A16C080F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797789965;
	b=KqHyVhge2GMZMSuimvYpht+0EAV61Rme67oxGN89lIvb+lJ2YVVFTmo/EhXY+MpbT+M0
	 DrEN/Yp/DScaN6U8NIjMgjrUY9UMPududpCD4DnacUQ0BHA5Y5bW2AYjnnx5G5Yre96g4
	 Kmw/EUZWlVkMYmnh9UvcVTA2LGfAhkft0t8wTDOCEfZZ9juXjxzbdQDY6d1mTtEPY4bdM
	 EcPqnvTvFiNIriFDbQKHpiIo3TOyqtZJwpuo9QtWiW32fCZlKj7PFflhXijUIZtImVvPW
	 w8yNfT3HQmW/DZpy8q0i58g1NYRR1kvyshSjWh/NNmZUngz4KN8Jictrt7ks//NknEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797789965;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=RN7ar2mfbBueWtSS4KMuQxMbKehCajSVmoWMFRU82PY=;
	b=Ov9IKk0eP2dMrZ/TBUc8pRzlu5JdfjQbp47sZBSXMpIw5mkEQz5NPuoDeKTQtmldCXm+
	 8n3X3z85YmBo42vYQ7p4tI99vMpg+2fgrM0TKcLxBmEIS1ZHdLxjNkP5ZVfYPLpNkiHQ/
	 9jcVBzNKwwCtB+bP+SgJ85Tu5l3abpOxz4hT8uJgaqVo0pdkbWUivKZbFIDPhJ2AUSAmO
	 UQKt2AMqavy35cL0CAaDWs92Pk+C1vI9T/IA9BOBxNPnux3E2vnJFkBG8VvURT3iEb2H3
	 QvwN4Zgu60HROLYUioXzinxUHMaEJQLc6WjDmi6iSsPDU3KVfceHdC1raUEQmS/zVxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797789965;
	bh=RN7ar2mfbBueWtSS4KMuQxMbKehCajSVmoWMFRU82PY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UPnyMbJUVQPKeQ3i5QT7Y6mXkYYaM7bhdZB+CvBQV0rPjGkj5zDcJ2snryyiQurbD
	 62j0gT8XNjkwJIqFurHzaL+91xkufxkIre+Rh5kZYkUOFbnK4rV9YhuLUOakGmbmnx
	 102aWXEA/8N8Zmzxu6ay2alhjrONTiONdWk7JG5XDs2hvUn25zZXU0QcCoMxB9kacp
	 xsfmMc6jiEkTPJMQH82ALRH9iQolYJAzjU+JmpGn05VqbeskxVSyOBSflzvSkz0yzQ
	 P0H0WpGkG65rBy/0bnHUC0H8cDUPc6b0tpllkTast8JBx4+xh7w/yD0iy8Ix0LPX1M
	 iQUEwVOJSb75A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A16C080F28;
	Sun, 20 Dec 2026 18:06:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF0092A8
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:06:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E09C440081
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:06:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id od3mIxnxnao8 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 18:06:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7FF8940074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7FF8940074
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:06:03 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 52B6919F5A5;
 Sun, 20 Dec 2026 19:06:00 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 19:06:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 19:06:00 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209110820.227403-1-angelo.compagnucci@gmail.com>
References: <20261209110820.227403-1-angelo.compagnucci@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <b022bfdbdd8c3f28b438964f0e0cbd40@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] configs/friendlyarm_nanopi_neo_air: bump
 Linux and U-Boot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 12:08, Angelo Compagnucci wrote:
> - Linux 6.18.65 -> 6.18.67
> - U-Boot 2026.01 -> 2026.10
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
