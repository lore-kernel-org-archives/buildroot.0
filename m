Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC95606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rdHeNFo4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SbeHDm8b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1EAAD80C95;
	Sat, 26 Dec 2026 15:45:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gmQrKbfMagJi; Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 48D8380C7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299934;
	b=nFYJj2en4C0Qd9JcK0XloZUYn9UyTy4uLWG2eAaMe3axDjQ7mJGpnHDWLgskAxOo+KyM
	 w0DXV7BaaAUvukFdPc2yCvm5ctpqOksjKBKHwkpm//m5xWo85a2WPZx5BV7Ts5l3YzkW+
	 I25EiVsxXaw1XFklaEIlYS78V+uGsjnb7jjWWdH6Xvev4mPYcdOthVG+wR2jvgoAlHPGv
	 hzWWizV08HSJqdCntV8XurFbC7Q2rg0l0xUvr8YcqOpTpdT4vh+0WCDySIWV9P0dY7kGG
	 +HjaVceGrIWdb2YL4PuPxYM8b30bGnwq+dfZmOYwyL5+bFT3Orx1virhZjJdiT00rYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aUOdMXBxd+6TxR8krrwjKkM4xbbJL7JE9VOADzNid4g=;
	b=JlFT3Za+tf4cCJLRrpWR2QImV1JkG2/xWWasGtHuF5MhHgzJXHb/u3O3ADTxsB9fm3A9
	 PVF3Bqom4E8s5nr/5cDIQnJTjJYO76cqsqNfJrEb7N26P0Jwp+NzOYI6yRmDhqarJ0XrB
	 y7jjJzaQ+H6sma3KkoeGuHDIQxcYsVDUUiu+nlSduZDOjNEbmH6zDok3PEph1GDhZjn/G
	 gqx0n1Fb2QEVNNhXMY90P6z1l34Dd0GFsMQeHrXmc6R8Fauum5pzeOKCc8GwYBwKB2nq+
	 kFJmCykweq4/2zOeKrI4E2LMAQfTmacRDvcs+obv3VZlYbtxYcoSrBmoorXG0n5Xj/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299934;
	bh=aUOdMXBxd+6TxR8krrwjKkM4xbbJL7JE9VOADzNid4g=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rdHeNFo4b9ipu7KQes0lWPt+McHSbjoFZNSMJbHOaj6QFzPE7gtVIM30w8+jFhHVw
	 4VbLyWFM7dn1QIFHeq5UG371HItdkAIckygrdX5MzMy1ngK+6LgVOtepQ+v+lfz4Hq
	 1ILX2vZdX3nIZSZVWYsED9hpjL240qMmhUzN5k82nMk1pLkvJQXTk6U4B8b8y1OnYW
	 vR7wjEdctlbOyaGa1JqZVn450J/bAeV4WpTee1oka/7jNoOSjEhhzKn4m+R4QlkxAa
	 qSGjYcFIDE756tq9uQVTShYvY27eKrZ4noLqS3Rza7IZ+ZmXTnH78kgeZw2myWKZOx
	 o5UnGIfKCo5ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48D8380C7E;
	Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA19C22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB4DE60617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nsvggRDUzgp8 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 02A60605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SbeHDm8b
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02A60605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:30 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxax8CuMct6mhTxaxIZvE; Sat, 26 Dec 2026 16:45:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299930; bh=+e5EH0DixiKQUBJNmOIX4l+crhs5BJYjhKlElUGn2bE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SbeHDm8bqkthBKLZi74wU52EgrxyY4AoCryAQqigvPwgBlUIhmKlYaIPogmtNsxRG
 JjPXCEGuW1Vadp2QX+f8z1fFp4FvgzSey+pLZkaGWmSP5FF/pKaR5W7o5ZrLqdbqsI
 3JGqVVnVePPFbk+W8O0EHBbo4t0X3kWGOW2Vw6NgpuUzecgm49IZAk1buo7mWzoBYF
 7ueFtwkZgJ6mwxgRCME5ZQPB+0Apl30Dk4WGuMPS14eHmYgUbZwV8PubYqS/W8yjC+
 I06bWfA0x8R62A0CFmZ7S9a97UEAOh0Qe/MhnT5CP6WA3xeaYZiqeOrzur/GfswjTw
 HaUalv4BPr3xQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: bernd@kuhls.net
Cc: buildroot@buildroot.org
In-Reply-To: <20261115110255.230943-1-bernd@kuhls.net>
References: <20261115110255.230943-1-bernd@kuhls.net>
Date: Sat, 26 Dec 2026 16:45:30 +0100
Message-ID: <179829993060.3125045.5510848238651975352@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAeObIHr51ZNcON5Xab4qRzQ1r33nNBA7TbTr9XrO/MjFLwSruvpujkgFVHsAIb47O3/uTNhEQ+a9mox5y4ClstXXAV2kKzFCofDXauQIRI8z1txDkVv
 EQ1/nSlULW5JIdrS9xqkykV6doUpnnct7adZ4tU73+MUhNZATKueTVc/tuLYWW0tYicuslEevJTeuC5pmyOWxOJ64V8MBMUBNPAcI7QfB2KoYcAtS3kuMM3n
 laQ5uvOpa58+pcYWvldwpg0rOlbNyLqGSft9CK7oaZQ=
Subject: Re: [Buildroot] [PATCH 1/1] package/openconnect: fix dependency
 order gnutls vs. openssl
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> +ifeq ($(BR2_PACKAGE_GNUTLS),y)

I checked the expanded configure options with both providers enabled.
GnuTLS now wins over LibreSSL as intended, but it also wins over
libopenssl where OpenSSL worked before. Do we want to switch those
existing configurations too, or should the exception be limited to
LibreSSL?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
