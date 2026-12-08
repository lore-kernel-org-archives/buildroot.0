Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D71D606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y/2agvbN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57EBA810A8;
	Tue,  8 Dec 2026 20:28:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9BIzzXRgWeYU; Tue,  8 Dec 2026 20:28:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5654580E25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761705;
	b=VgabcMkBn8MJJAODe1ig6nMhA0uw+NDW89fO1qIKsnvXpsrqkQf3NJ2xHekx5J4xNrnR
	 uiPZcKrWnqOdNyUjWdUTETCdRoHs8tw5Bs/dyJNd300XQn93zO9WJB7XOd30HL5E137Li
	 bFoN302VXrr4VGoW+3+vjgphHoVMEDk71nwgjx8iAWb23C5NEczo+aJcz5YfE0DIJ90aw
	 b6j6lwEFciNTuP9EEDuh9TBelLPZFYHuzGPW95DwTJ2Z+eY6aZHTz8Bl1cZ95S4+oC9aw
	 i4kvIUaT9ii9raeFRNalGGE6lKV3ibS7QEjo+prfcwaa0uBGJUR6wadKQuagbxcDAIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=/JsiRgKLHysJeJcpb/lOoYlS4BpU9tmOaIUmbKPEmn0=;
	b=N7zBFQLpX4tUnMGOB/WdtS/7TZYeoLTdu0qPtBFQ+3aEvXv7/3zisPdhXp5dxk1IB89x
	 u4DSGyDHLPuE5szl2TEU5FANN6SFcQxuF7p84DzfC9Y8aE9Ft9dA4bjDMX8/Yi8vz/WQ+
	 AFso+3lgI7BuAkNd2x4i3ePq5ktqEJcM5rqE6U2JFwW18KBa/0OuRCBHddcRv6Gmmjlth
	 5VaoepdgJmVqJGHU2SWZsU86YNMBByszWWRbju1y+UUMGsxxuNR15rAM23kWlPv0F1SYZ
	 t3S3SRtr5dAe5Xh2V2y9tS2V65d3lqR6iosxNa8gePSMClbxO9xRC0mVZOBmXYbBD4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796761705;
	bh=/JsiRgKLHysJeJcpb/lOoYlS4BpU9tmOaIUmbKPEmn0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Y/2agvbN3QpDRQoaE7oqvNk3vPZgizNFAEjpzENYipy089sKEdYWyyxYXWnZZnSS8
	 BGyGNO4pTphwGQnov5o7I72cGGIlGcOrRNvH7dvWSMaimyumuI7QDmX72OAwbYsNM0
	 Fl9cFUvwlbH6vhEY3oBQl0nbo3xgA6UsJxOM9MNtsftCan3wrlb8KEmuCnEzTaeeDk
	 WKvUcuFw+m6BxMkwSI3a8m6uhNjDSTcK+0HSPA9VkdF9Muv/HkFNGf0D8CcS6RQrum
	 FoiD2DWsFzueNgh6XSS7xcS3HU73SIGl+EizgirLdjBpdkT3sejgsnHdKojsiDJ2+9
	 eKpEzfvacibOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5654580E25;
	Tue,  8 Dec 2026 20:28:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 411F037D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:28:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 272126088B
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:28:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WEitZIAUz2ZV for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:28:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C1BD860668
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C1BD860668
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:28:22 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id DA705780331;
 Tue,  8 Dec 2026 21:28:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 21:28:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:28:18 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261208110405.2367818-1-yegorslists@googlemail.com>
References: <20261208110405.2367818-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <362a997fda6699459e6fdc62b132d190@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/usb_modeswitch: bump to version
 2.6.3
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:04, Yegor Yefremov via buildroot wrote:
> This release fixes the link of the static dispatcher when jimtcl is
> built with its zlib extension or ssl support:
> 
>   [...]/sysroot/usr/lib/../lib64/libjim.a(jim-zlib.o): in function 
> `Jim_Compress':
>   jim-zlib.c:(.text+0x3d8): undefined reference to `deflateInit2_'
>   [...]
>   make[1]: *** [Makefile:41: dispatcher-statlink] Error 1
> 
> The Makefile now adds the libraries listed by jimtcl's pkg-config file
> for static linking, so add the missing host-pkgconf dependency.
> 
> Since commit 283821fc31c4 ("package/jimtcl: bump to version 0.83"),
> jimtcl enables its zlib extension and ssl support when zlib and openssl
> are found, so this failed whenever they happened to be built before
> jimtcl. Since commit a416a8ef0972 ("package/jimtcl: fix optional
> openssl and zlib dependencies"), which made them proper dependencies of
> jimtcl, it fails every time zlib or openssl is enabled. The issue
> therefore affects 2025.11 and later (randomly), and fails consistently
> since 2026.11 and on 2026.08.x since 2026.08.2.
> 
> Fixes:
> https://autobuild.buildroot.org/results/40e1490b9b64f96b5574bd8cd1ceaa4e6d50b7ca
> 
> Fixes: a416a8ef097250ad6acb9b073880ed2a44f7df62 ("package/jimtcl: fix 
> optional openssl and zlib dependencies")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
