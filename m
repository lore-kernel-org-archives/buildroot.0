Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9990D606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d85/w1QV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69F6B606EA;
	Tue,  8 Dec 2026 20:23:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wo8orCYcMJj6; Tue,  8 Dec 2026 20:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55D936088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761434;
	b=rYsfK/3HRVo3Itd8Qx/HeUYkSvXnW78+b7AkrRiL/f2vt22f4jfvZ9IC+prJ7uowEAix
	 ZI8twprs930OkmF1k17Id/UAerw7jtjF2HvghyaI53rOq3Z6NTDI14dpI76DahISULxDR
	 zFdCEml4jx78I0FHbi9RqQC4mwV5lkqz5WKZb7QtXwD8M72xIjYuZPNshqSzHnLV3kwFX
	 SLWNXCHyHC7UTg0s9Rw6X5yE19ydiVKj9+1hjPMfu+mvhuHDVB1tZOMhrsAw+RlR+Z020
	 AgG06yeShsekcanuR/uHo7K5vLC5S1bqNITnd3cYFNViVFf27SLhe9IDRyQGmKePK6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=W4Lf1GwdFpHW/bKsEDXYly6Wc6Pyi3M5d/q/FHvCveY=;
	b=YPqvB45GhlCbaxPIAGDskGL1CGBSMgIRppG948aele52kMMJhWmsDwYTsfXQ8E9HBIUW
	 Jj3Ged6CrVq584onM5PrxpnonV51VBlZoiRw1Meceb7L/a+xGXd/JcddBi2YXGF8CYffH
	 o4xquES11SskIU5qQhGiieg1cmrTkbbCZ18stTIB4Kbxdyf7uLk/dXNxhIRTfHcMCuxiO
	 rw3G41Y4WzGXjfrbL6o44lspCt8h5+BakTLQr7Jzd6VvwxpBsVexm6XLdnX+6Y9KHZOQA
	 l/jE+6d9NA346e9B1ln92J4NtsDCrR0YWtQYiSVVK/RlDQo4eJV8fjJHDabU8GDA6hQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796761434;
	bh=W4Lf1GwdFpHW/bKsEDXYly6Wc6Pyi3M5d/q/FHvCveY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=d85/w1QVZHvrxkQjHd238+3ibHSaX7TKv6FezegPUWXieaMTVwshU6iwU2xyV8tit
	 IRuiGf1XIG+hNmWr4cb4gXkkUE10nncjMqPcCZSOcbWJauWomshGu8smymSMAie1Rh
	 b/R75ptaMXecN5mqWKQQ8IB0Z4YpSt0/AEi7+OdBWqzxW1JErDKplHmMwiolreK5F+
	 Ot4CP3AuZNcm2U+rJEkyZeKLRvVWDtRIRCI1Y4BvGPkTTW1Kg6uw1Q1CYLqYzwra3x
	 pnneYVfimyvbP94FceVAPt4gvLRwru6by3cK5Bjk+pePZuhDWWCFRUMhZ+yeb1KyXJ
	 GJH7pRvvG3eeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55D936088B;
	Tue,  8 Dec 2026 20:23:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DD61317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:23:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F227810A8
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:23:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uYzf5LpB5Ot4 for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:23:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A575810A0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A575810A0
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:23:48 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id C012513F879;
 Tue,  8 Dec 2026 21:23:44 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 21:23:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:23:44 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, =?UTF-8?Q?Adrien_Gallou=C3=ABt?=
 <adrien@gallouet.fr>
In-Reply-To: <20261208131746.4146943-1-yegorslists@googlemail.com>
References: <20261208131746.4146943-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <b1a08e6305a5c554cd86899765815e3c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/bird: bump to version 2.20.1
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

On 08/12/2026 14:17, Yegor Yefremov wrote:
> The BIRD project moved to https://bird.nic.cz/, and the old download
> location now returns 403 Forbidden:
> 
> HTTP ERROR response 403 Forbidden 
> [https://bird.network.cz/download/bird-2.15.1.tar.gz]
> 
> So switch BIRD_SITE, and the URL in the help text, to the new
> location, and bump to the latest 2.x release while at it. 2.20.1 fixes
> several crashes and buffer handling issues in BGP, RIP, RPKI and the
> filter code.
> 
> Drop both patches, which are included in this release:
> - 0001-configure.ac-fix-build-with-autoconf-2.70.patch, and with it
>   BIRD_AUTORECONF
> - 0002-BFD-Fix-missing-keyword-declarations.patch
> 
> The netlink code now uses the extended ACK support (NETLINK_EXT_ACK,
> NLM_F_CAPPED, NLM_F_ACK_TLVS, NLMSGERR_ATTR_MSG), which appeared in the
> kernel headers of Linux 4.12, so the build fails with older headers:
> 
> sysdep/linux/netlink.c:87:35: error: 'NETLINK_EXT_ACK' undeclared 
> (first use in this function)
> 
> Add a dependency on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_12, with the
> corresponding comment.
> 
> The README license file changed (new home page and URLs, reflowed GPL
> notice), the license itself is still GPL-2.0+.
> 
> https://gitlab.nic.cz/labs/bird/-/blob/v2.20.1/NEWS
> 
> This is not caused by a Buildroot commit: the package has downloaded
> from bird.network.cz since it was added.
> 
> Fixes:
> https://autobuild.buildroot.org/results/4406a09011725469abee4c3b83729a457a244aa6
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
