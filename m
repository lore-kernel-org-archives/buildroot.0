Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F36E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 14:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L4l3uttB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06F7140C52;
	Sat, 12 Dec 2026 14:09:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZ5clrLBHEwX; Sat, 12 Dec 2026 14:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D4BE40ACF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797084588;
	b=J/o1pBCn3iI+oj1a+iHHW5nTfqfUzGjPT5A4Z6iMUo+D81e5WqLVFPg3bzT4GXQ+TYm3
	 UiX6pEe/G7EQxehkvO/NRgCxcR7b7TrSdmzdzx4DmjR8b70Xc84OFMy8iR/P1Ldb4wLWr
	 D2q6iA2cJV2C/AxvVyttIGHpgSZZb2b6T9dur2OMU50suIUZWmbLTJAYIS3YONCZHsOJM
	 vGdfCIL94YJKXsWNgi10tfuMMC4OPclq2CXmPiidF+YG1BJx4g/VNxrGUZkZz2Gjmolio
	 KwGNbCFBU/OrnmqXC54gn+zpcrbQyCl1uTKM+TvfnCfVZIEpzgjs5PbmxtBhnEAatKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797084588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=5GBwM5NSLsWvo43J0o7cgcwU/0blLgqchEv868y7UiQ=;
	b=JfGnobRc+ePEtvj/UspLOvYtVQgiwBJ1aodI7KNU7dqX3iD/DAfEQalgAZADwbBKBWcp
	 /uaeclHfKwjqL18aEicvrR9iPd74A/2SVzFT00eHmi7cVb2gxkI0P+q91FTVTZRtZcROd
	 S9R9c6yOf6ia6KTZ/kdQ4UEaUV8AZ14D6Q/CEa/x/6F/3ILVW4OqebE7jN1g8FZBRXhnz
	 PrGrvLUT6XyeUCSSigz+70amyBCtaP93trRVzrSbknxDzLUBG2vY3x6CGbXMLJVR9YGJb
	 Ym6D69RJ+aIOn+BznjN193zOQuCt2npUMMkBWN+UYFfzMHbPAGcTZS7qFzgnCwWik0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797084588;
	bh=5GBwM5NSLsWvo43J0o7cgcwU/0blLgqchEv868y7UiQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=L4l3uttB+u9a5Rm1QXHbj6ZcHFJNOZSaJUiZfk81tp3xvh3Y+aN0pHMFPEQCIrupu
	 7s/q96SAiGaHEIQVUru4p2ndcHvo4mSsWTVM2LHfeut78PmGATv0adafLrd3TPvd4h
	 1i+zvtL5qfiFePr34cwezRtfGYbMU9jqcaqI34QBJD/b76Hnl76fdJHqMY3iC5lxiA
	 U6LpwVfi+gMwNxiqT00WJvz5sNMtMcES6sy8BelqIbVKwZ1Yxv82RYH5NiBmhSqeLH
	 G/ug6uawUVyMuuOElth6ZuLBEuTNDGtXtmvHhHZEFSndxadbC6Zn92dZoZf29kIweD
	 dsn7fFmoebw7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D4BE40ACF;
	Sat, 12 Dec 2026 14:09:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C5D9036A
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:09:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C38376069F
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rh1x0Uejkf89 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 14:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 842E060604
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 842E060604
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:09:44 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 04BAC7804FD;
 Sat, 12 Dec 2026 15:09:41 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 12 Dec 2026 15:09:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 15:09:41 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261028113423.3132059-1-yegorslists@googlemail.com>
References: <20261028113423.3132059-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <243042e5f50b17f7c973e8e717e58122@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libical: fix build with toolchains
 without SSP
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

On 28/10/2026 12:34, Yegor Yefremov wrote:
> Since version 4.0.0, libical enables the OpenSSF compiler hardening
> options, including -fstack-protector-strong, whenever
> check_compiler_flag() succeeds. That check only compiles a test
> program, but GCC also adds -lssp_nonshared -lssp when linking with
> -fstack-protector-strong if the C library doesn't provide the stack
> protector. With a toolchain without SSP support, the check therefore
> succeeds but the link fails:
> 
> [ 50%] Linking C shared library ../../lib/libical.so
> ld: cannot find -lssp_nonshared: No such file or directory
> ld: cannot find -lssp: No such file or directory
> 
> Add a patch, submitted upstream, to also check the flag with
> check_linker_flag() and only use it if linking with it works.
> 
> This issue has been present since commit 410b9c87c26d
> ("package/libical: bump to version 4.0.7"), which bumped libical from
> 3.0.20, which did not have the OpenSSF hardening options yet. It does
> not affect any release yet.
> 
> Fixes:
> https://autobuild.buildroot.org/results/36a8ce7ee6581bd24ec013d8564bc3214400faaa
> 
> Fixes: 410b9c87c26d5d5eaf44b2b2362452febf887b06 ("package/libical: bump 
> to version 4.0.7")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
