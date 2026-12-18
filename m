Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86831606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nn40+9CR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F0B56067A;
	Fri, 18 Dec 2026 20:32:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EtvdAs1-7A0q; Fri, 18 Dec 2026 20:32:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6FAA060FAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625941;
	b=Dt4VPk+3mmBFc+Nq0LRwkfE6+H41+hcLRm3Sn8eO2gq2Yd8XaJqgVAnmqO73t6mmVfu8
	 VwFVy/P3PpTEa1lsVHgwCfSJ9a+4Z30XY9Br8WZAA0ZhfWlN1TY55N+3blJ54Tj+VbHNL
	 z8X9e5rTqNq1s4mHw0MQ0bC/6xVxPSJHO2SQ2x1laWLEWd39j9kWtj4Ei/n4jqUM9nGXP
	 IbKN6OswRFfyEQGzOOtKQ/xchbpxkg+Mw5ufNc6hI4SMZHwCSiX8QR4uwkiChm56+JEdh
	 V4UgXdRi9MWYPG+ISFDiNt3pEdqNEwvbD/XGvRIxTqjzcMlSCVPr/1Ztd7uDMm1x5yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625941;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 In-Reply-To:References:Date:To:MIME-Version:Message-ID:User-Agent:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mq0IiXI0L8bTPDmqMkWhlgcHB7uyqjrlmXbstUs0A60=;
	b=nvCDcN2D0lxO1e5ml8YLeJvF11h+eCKSh27ryBLgxRDpo4K7sEsxGRCiZ4OLAyYjArXs
	 pk5V47Ykxh85X8eGiVhbndMorTknCDM1QpyGFcqHD4wzB0hGbts1p4SVuDcY+Nccm7AAI
	 q5Iyf4/9EgE/5GwoRl8VidYhEYv05YGy2U9vG2QfWa+WQts4kVsNyJch3Lpey3pB9lDVD
	 WvSkjHYxs4I6OunCKkev4yHLhuEZAN9Qf4iCVgjiDKAQV8TvaKqeoHHkh7bgZiB5ybDvn
	 QnC78fyGCIBT2itvpujQK+1GruHatNZQzdTGq00TPIFNQD28FywLXObzzsbpLj1swWg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797625941;
	bh=Mq0IiXI0L8bTPDmqMkWhlgcHB7uyqjrlmXbstUs0A60=;
	h=In-Reply-To:References:Date:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Nn40+9CR3lDrOMw16CmKf02qWv2Hl8pTeC1+qh1BUyaXuOByd9U1d5XPDgeH2AsaH
	 nboNgGACy6o24iNe4CHLBwnqHNNlaL2cHLeWNt6fsTSHNSdOdh/ehNlh2D5nt3h8Iw
	 xrFbl+G5Y6pUlxPkClksGt7EfPLkIHTFgpPcH5Nt5Au90oNSL8Qxi2edHDFYI3c03A
	 0/FmYLnhGv6kV23k4PVTd7Zfr4/49kRxoBm48DdYJYh0qJjeHAQpGCLiGxRV/yWyTe
	 w3v3OapmpekefyzoKlHs2Ay4/RfrUJCcZB77q5UVhEOfXBXsiF1KyxpZ3mYj8x2V3E
	 H8vSAmy1CwqDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6FAA060FAC;
	Fri, 18 Dec 2026 20:32:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CD85A58
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:32:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 53D8C60FAC
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:32:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id avFczqMUvlfE for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:32:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9AF2F6067A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.201.24.99;
 helo=mail.heine.tech; envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [195.201.24.99])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9AF2F6067A
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:32:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 38DEF1814BD; Fri, 18 Dec 2026 21:32:15 +0100 (CET)
In-Reply-To: <33a83ea2-467d-4b04-b4f6-7945b6e374ef@bubu1.eu>
References: <20261215155757.737658-1-buildroot@heine.tech>
 <20261215155757.737658-3-buildroot@heine.tech>
 <33a83ea2-467d-4b04-b4f6-7945b6e374ef@bubu1.eu>
Date: Fri, 18 Dec 2026 21:32:14 +0100
To: "Marcus Hoffmann" <buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <c3f8f03b-3e4b-7707-661f-803001ed1611@heine.tech>
User-Agent: SOGoMail 5.12.14
X-Last-TLS-Session-Version: None
Subject: Re: [Buildroot] 
 =?utf-8?q?=5BPATCH_3/6=5D_package/boost=3A__enforce_?=
 =?utf-8?q?GCC_requirements?=
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marcus,

thanks for looking into this Series, highly appreciated!

On Friday, December 18, 2026 18:20 CET, Marcus Hoffmann <buildroot@bubu1.eu> wrote:

> Hi Michael,
> 
> On 12/15/26 16:57, Michael Nosthoff via buildroot wrote:
> > in Config.in:
> > Add missing compiler version guards for packages using C++11/14
> > GCC 4.8 for JSON and URL
> > GCC 4.9 for Wave (needs <regex>)
> > GCC 5 for Locale and Nowide (needs libstdc++ features)
> 
> So far I understand this.
> 
> > 
> > in boost.mk:
> > GCC before 6 defaults to C++03, so version guards alone do not enable
> > the required features. For these compilers, use GNU C++14 when Math is
> > selected, or GNU C++11 when a selected library requires it. Preserve
> > compiler defaults for C++03-only selections and GCC 6 or newer.
> 
> But you lost me here. Could you explain what this is fixing/working 
> around? Unfortunately I can't follow what this is for right now.
> 

The point here is that when you select a library that requires a certain C++ Standard
and your compiler defaults to a lower version the library is just not build.

For example: If you have GCC 5 in its default C++03 Mode and select Boost.JSON this library will
not be built. This fails silently, so buildroot won't see a failed build. 
So what is done here is passing cxxstd=11 to the boost build system. so that the compiler 
is used in C++11 mode.

The Logic is a bit complex to read as it has to take into account that GCC 6 sets C++14
as default. So if you have a GCC >= 6 nothing has to be explicitly set. Further C++11 never was
the default version of any gcc, that's why there is this check if GCC >= 6 and if not we have
to check which library is selected to determine if we need C++14 or C++11.

Is GCC AT LEAST 6?
|
+-- No  --> Compiler defaults to C++14
|
+-- Yes --> Is BR2_PACKAGE_BOOST_MATH = y?
            |
            +-- Yes --> Set C++14
            |
            +-- No  --> Is any of these packages = y?
                        - BOOST_CONTEXT
                        - BOOST_COROUTINE
                        - BOOST_FIBER
                        - BOOST_JSON
                        - BOOST_LOCALE
                        - BOOST_NOWIDE
                        - BOOST_URL
                        - BOOST_WAVE
                        |
                        +-- Yes --> Set C++11
                        |
                        +-- No  --> Stay with C++03

(what is left out of this logic is the case when the compiler doesn't support C++14, but this
is handled by the guards in Config.in which requires GCC5)

Is this understandable?

Regards,
Michael

>  > [...]
> 
> Best,
> Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
