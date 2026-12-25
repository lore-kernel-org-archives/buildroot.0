Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFE0606A320
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LssnSm00
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B63680DFF;
	Fri, 25 Dec 2026 14:04:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y05WUtNem9z0; Fri, 25 Dec 2026 14:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7C73780E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207476;
	b=Vuh/Y+14BH919zNG4KAU+FnbFR0yUy1FwqfkHpCATIY8I4kFB5+a6JSCTGYEg6OoJnVB
	 FbLDwib51D8dmAT5Ibn0hG7l9hFuIlwG5itr3+t7aCopfq6sulRx1KM04Dr1+YNohZQrk
	 evLRXcuA+iAhoSy1RXHoTrIu8EsuJk4kO06hbSoUbirEcM57FILOg17QeKsOmNL4+wyfL
	 bJ4gwpoENEoikNuberpGmGluueaXjjUAJ3nXqwrcrXpEMVduiaXyYcgdCeafaFp9TrsAQ
	 may8ohHZ8ucULYLnRwtVQ2tHjBymjujxCZs0j2woOuv+UPzZjmPzbpWLit28dn1BLRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nu5zjSEOnaHPnZMAlgLUs7J4fMO4A2+cmEnnzVmdLMI=;
	b=HmYNFe9d3xgE8rW74ecnpXmouAVgspODY1hv8vbGyzrJ5ca6WBfVvvHqt9oGModEWFT9
	 cz5b8H60YqL29IgYBdyiAkjGPs5FIFWA5DC9v29tnxGeJckvEajcJaEe8xT2KsrHN6vAm
	 hyy7cLcVixzXCs5PRaR/FWKnP79MRbqvonsThoNe0tYbeK7CQr+BUydR1lsPh/rWR/gSd
	 of5dgx9VUlAiAWchJsDohhjiDfJLH01Gz5U2swIgf5RA6zNVAZHY5Y3w4TtVvHD/h7FP/
	 eZy3EKrcX7uN29N+b0oeZBiOtHv250NaZIXZ5R/iTxpDszk8/dRm3cx04UA27XRwHIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207476;
	bh=nu5zjSEOnaHPnZMAlgLUs7J4fMO4A2+cmEnnzVmdLMI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LssnSm00Ffn64D+ul43hjafKXe3FGOuAPDdmd2nUwoxlhFus7vlpZVxK3lp/57sDO
	 D7+m40QBeXZC0Mzz5pMtcLTaitnaTCJhNB+IpjTdHMBx7BLghpfwktfx0mAgaVP2wP
	 qlOzn2G5wVMzuZThlIeNpHNxl5h2/9htD/E09bByMHfCrdC0ADaN8Mdy5bW0pvblwF
	 y9xYURj5QU5oiiNnO7KRkoeNKnNeKXnY+sT4Mt7Z3E2LXQjw2HSocwaSmRGZ1i7NLR
	 lwjfRnrP05EI4Xg/lS7g0nIUw1p8p+elJqsMC5wBuQSqoj0UDJHo6hoMZOxovjYPSp
	 pB23YOrJApBzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C73780E1C;
	Fri, 25 Dec 2026 14:04:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8843C6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:04:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79FDC4065C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZNsDKHheCklz for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:04:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 84B8540656
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 84B8540656
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:04:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id AA0711A1C08;
 Fri, 25 Dec 2026 14:04:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7E511602EC;
 Fri, 25 Dec 2026 14:04:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2856011550051; Fri, 25 Dec 2026 15:04:30 +0100 (CET)
Date: Fri, 25 Dec 2026 15:04:30 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Message-ID: <ay532wGyhtrzC6Xt@windsurf>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222134652.702500-2-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/libnetfilter_conntrack: bump
 to version 1.1.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:16:48PM +0530, Shubham Chakraborty wrote:
> For change log, see:
> https://www.netfilter.org/projects/libnetfilter_conntrack/files/changes-libnetfilter_conntrack-1.1.0.txt
> https://www.netfilter.org/projects/libnetfilter_conntrack/files/changes-libnetfilter_conntrack-1.1.1.txt
> 
> Switched the tarball from .tar.bz2 to .tar.xz.
> 
> Removed 0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch since
> it was already merged upstream:
> https://git.netfilter.org/libnetfilter_conntrack/commit/?id=21ee35dde73aec5eba35290587d479218c6dd824
> 
> Tested using:
>  utils/test-pkg -p libnetfilter_conntrack
>  (Result: 6 builds, 0 skipped, 0 build failed)
> 
>  utils/test-pkg -c /tmp/libnfct-rdeps.config -T bootlin-armv7-glibc
>  (Result: 1 builds, 0 skipped, 0 build failed)
>  utils/test-pkg -c /tmp/libnfct-rdeps.config -T bootlin-x86-64-musl
>  (Result: 1 builds, 0 skipped, 0 build failed)
> 
>  where /tmp/libnfct-rdeps.config contains:
>   BR2_PACKAGE_LIBNETFILTER_CONNTRACK=y
>   BR2_PACKAGE_CONNTRACK_TOOLS=y
>   BR2_PACKAGE_DNSMASQ=y
>   BR2_PACKAGE_DNSMASQ_CONNTRACK=y
>   BR2_PACKAGE_IPTABLES=y
>   BR2_PACKAGE_NETSNIFF_NG=y
>   BR2_PACKAGE_SHADOWSOCKS_LIBEV=y
>   BR2_PACKAGE_SHADOWSOCKS_LIBEV_CONNMARKTOS=y
>   BR2_PACKAGE_SQUID=y
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Both patches applied. For the first patch, updating
.checkpackageignore was missing, so I fixed that up. Thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
