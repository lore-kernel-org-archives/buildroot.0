Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA490606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 11:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MbZ/vpaV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF857406F3;
	Sat,  2 Jan 2027 11:36:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y-SSkKLRatmv; Sat,  2 Jan 2027 11:36:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E4AE40656
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798889812;
	b=Mi/rbne+wy37af4IexOgG0MhXlR/TSbDIdKaqEo6WStnRCtnxvxg1yRF6RukznZkkl/r
	 dMuVWEe8wwVM6GvyoD9+5SyJFgu02nL9zv9Xd5Drq1ek1TWs3yrhYXq7nYH9XwyKxhGn8
	 P/nHnhDwJavhgYsSHXMI/FIsacGEc8sEGJTDbgXZHV58nGPdmCvNzrEZsGXGWQDp3KiT7
	 ltA4ztNDi/nZDtP0nofrarWEOfCssWm6cejo6nq9O+oUO9LqHVEMtQM97gWyz74faTv17
	 32alWX817gWAv4I5Ccr4n6t4ljlO6wW4+QTT4qLYVDZq64M+LoAPzSKdbl1bjmqanRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Y8Ho/tfxWlc9U22gs0qDaqkAS4B3ZmEjhC9dgTWYlp0=;
	b=RZN3u3Q/Aq9NUTf1gfDXZq7LDQI69Af6rXYjEmJWK6zoyp6g2y6GukY8QxwwSlPk8hH2
	 Ri5x+hkaQZWwRsshQKzo1KxGWnr13MZtIsJiN+Pwyi3tdO6/m8KHsdrvhjlfm1MjqojBW
	 iEgRc81Fu1ABISa/iqy6e4fPD5P4AT0I5JhOPBI4DCuDz2joLmyRjuruPAn5FNQ83hvqS
	 lCXgwA5rOn5KjzvgT893fPwB4j3D9DMer9ap6R0XzEdTo+KITR93j7vvM1E3oDmDxKGaG
	 fH8TuQhMIhEYm82/uLq+ay0HR0dX0L9AnoVPbe52j841BW6x6/DrU1GyVNcbiI5OJjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798889812;
	bh=Y8Ho/tfxWlc9U22gs0qDaqkAS4B3ZmEjhC9dgTWYlp0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MbZ/vpaVfpeQt30OXY+EROLx6BwubKiGBjkTIuddKV+zYxNpYSJkEP8jkZ5pCoKz/
	 KyQXi+BWIdISq0v4kXeI1rd2jBCr6lP1YeBLvodlSRJGJHSYvK16rDt3qnT2LCa2zO
	 lEXnnlgY6AgLE4owFLYJSh56sK8js7kI1EY0vL4UxEuhlnHqMP6X33lOUStMnDsYL3
	 sF74weBmD4VkA74XjYXyBeYKTBIyosf8LVKqwgZnqPpCATyGRAA+ZkrKzLnp4HFdjC
	 51hDHgujkS73i7o6cvL+2aLGTxtqpWa+7fNFmYbUqN+XP2bk++nZ5BK9NJOqX2oEBI
	 LgW/DwGtQ72yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E4AE40656;
	Sat,  2 Jan 2027 11:36:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5E7CD7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:36:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BBEC160618
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:36:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eq7FzHnzLBHk for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 11:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6731460613
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6731460613
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:36:48 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 76ED578034E;
 Sat,  2 Jan 2027 12:36:41 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 02 Jan 2027 12:36:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 12:36:41 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Daniel Price <daniel.price@gmail.com>, Martin
 Bark <martin@barkynet.com>, Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20270101162643.1284306-1-thomas.petazzoni@bootlin.com>
References: <20270101162643.1284306-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <8a19cb803c3c483d510660118c17afb0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/nodejs: security bump to v22.24.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/01/2027 17:26, Thomas Petazzoni via buildroot wrote:
> This is a security release. For more information about the release, 
> see:
>  - https://nodejs.org/en/blog/release/v22.24.0
>  - https://github.com/nodejs/node/releases/tag/v22.24.0
>  - 
> https://nodejs.org/en/blog/vulnerability/december-2026-security-releases
>  - 
> https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V22.md#22.24.0
> 
> Notable non-security changes:
>  - deps: update openssl to 3.5.10
>  - deps: update undici to 6.29.2
>  - deps: update llhttp to 9.5.0
>  - deps: update corepack to 0.37.0
>  - deps: update minimatch to 10.2.6
>  - deps: update simdjson to 5.3.0
>  - deps: update zstd to 1.6.0
>  - deps: update nbytes to 0.1.5
>  - http2: send deferred RST_STREAM on stream destroy
>  - src: fix build with --shared-brotli
> 
> It fixes the following vulnerabilities:
>  - CVE-2026-143941: http2: keep FileHandle alive during in-flight reads 
> - High
>  - CVE-2026-143942: tls: reset authorized when renegotiating - High
>  - CVE-2026-143943: tls: handle bracketed IPv6 server identities - High
>  - CVE-2026-143948: crypto: avoid prompts when parsing public PEM - 
> High
>  - CVE-2026-143884: http2: detect termination after GOAWAY is sent - 
> Medium
>  - CVE-2026-143936: http2: retain inbound DATA memory until consumed - 
> Medium
>  - CVE-2026-143937: tls: disable resumption for PSK servers with no 
> session id context - Medium
>  - CVE-2026-143938: tls: treat an explicit empty ca list as own trust 
> store - Medium
>  - CVE-2026-143940: tls: apply crl of a certificate-less context - 
> Medium
>  - CVE-2026-143947: tls: harden external sessions with SNI binding - 
> Medium
>  - CVE-2026-144275: http: redact credentials in unparsable proxy URLs - 
> Medium
>  - CVE-2026-144276: https: prevent per-request identity check reuse - 
> Medium
>  - CVE-2026-144277: tls: only resume authorized client sessions under 
> verification - Medium
>  - CVE-2026-144283: tls,http,http2: stop dispatching on destroyed 
> sockets - Medium
>  - CVE-2026-123873: permission: check heap snapshot destination - Low
> 
> Assisted-by: DeepSeek Flash Latest
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
