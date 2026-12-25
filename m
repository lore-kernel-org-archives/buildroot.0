Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA36606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ifdhkgfq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1799C80C0F;
	Fri, 25 Dec 2026 14:37:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nfMYB06S1Aod; Fri, 25 Dec 2026 14:37:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4196380A54
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209440;
	b=Ki2m9C4sa99jENqsePFvKoP9Vg6ajbb2FQk1Kf8UeseNO6H4jSeugDYTGKJPp0EAuPY+
	 Tdel5v6HDbl8E5HeYSWdg+nrBzEom800fP3aUbFZuHjHJyJ7Fl97W2lOfTl11E4NLlYnW
	 ircakN4jQ9GAgUQrFX/Z8FC9sPF40ATBDZzu711S+FTssMmReuAKqq2heCAhRXVa7HtuX
	 BYoElq7yhuc5lOUu2K0mmxTACk/ske7b/RV+36OEL4rfQ3ZylqdcvkoV/M1wB4hYKapDM
	 +hvrat69t7NTFGtNj+2J711JB6fL5zJ4eNpGST9kmOjZ1glcQLnTTGXVZ1imLo2Eu6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lfFUJkeWyfZRVAsmY6k63tm9mVpHb2JNldqSBNI8rco=;
	b=g13Xe/70DABwMwQqGacu0UXn8LllG+IZnlIeMykuVjmBfyJp7lPVtr/GlqTp2t5RJaDE
	 wdLFdy7KTpAVJQo+r+yWVnMl1Sq462A4DNf5fzY9hIPozG5ZlNyrpXSnw5GqhAlbWfw6w
	 XRjKJS8ma2dV9swdaSwWPgw6MluvKdAaiVN3fzTxdBfddl8H58a8YwVv4BZP2JmZ4IGCh
	 IQTyp7bAy4P2nJulr5C4tuF1H5zDw1Cq8tPmoxep4p0Ddlt6qXIIq6luHsEbVmufvBgKE
	 tQSQkan6yzUcfhgHqpdIefdXoYQcfJamBtnzDcfPIuAgflRphhR70lomyuSR2+CxEKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209440;
	bh=lfFUJkeWyfZRVAsmY6k63tm9mVpHb2JNldqSBNI8rco=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ifdhkgfqx6GTN3DZ9w5DhYc7tiaXEL4WWvkLg+UDe0sdprHfvKVSSVJ0uhYOssYiX
	 TzkumYLOZ8C/cPfvKFDApcEmyJzLEOOqCaI0zHW21e4flCndJtnaviWxg3d54aQ8/c
	 7N6Bho4y/r0u/gzMjN9IdfTQeYFWBnP6LPJvccnteT2nF72ORNvXU4+WPrSft0g42N
	 EQWGEA2cQ8BEX+Oz8fObOOPVO6Mx5PDiJuIKeDc8C2zSmf7yfpbOH2x2JxWIyqJGDY
	 Qc1QsMrGGN2imYOifql2gExMTXewytJjNEZyUV2ROo1MVmORBHlSAP+YfrSupyLOZ2
	 gKLaVDBxDRa+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4196380A54;
	Fri, 25 Dec 2026 14:37:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E1F4266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:37:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E681580A54
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dxryfuyzmvOw for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:37:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D53AD809F5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D53AD809F5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:37:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D63E81A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:37:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A3507602EC;
 Fri, 25 Dec 2026 14:37:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A3E8211550051; Fri, 25 Dec 2026 15:37:11 +0100 (CET)
Date: Fri, 25 Dec 2026 15:37:10 +0100
To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org
Message-ID: <ay5_KlgtT2rDmwEd@windsurf>
References: <20261222071558.2130364-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222071558.2130364-2-buildroot@heine.tech>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] support/testing: add protobuf runtime test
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:15:58AM +0100, Michael Nosthoff via buildroot wrote:
> Add a small runtime test that uses protoc to compile a protobuf
> file. Then use the generated header to serialize and dezerialize
> data. Also try to deserialize truncated data.
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> Assisted-by: Github Copilot

I've applied, even though there one small thing I would have done
differently, see below.

> +define PROTOBUF_TEST_BUILD_CMDS
> +	$(HOST_DIR)/bin/protoc -I$(PROTOBUF_TEST_PKGDIR) \
> +		--cpp_out=$(@D) $(PROTOBUF_TEST_PKGDIR)/test.proto
> +	flags="`$(PKG_CONFIG_HOST_BINARY) --cflags --libs protobuf-lite`" && \
> +		$(TARGET_CXX) $(TARGET_CXXFLAGS) -std=c++17 -I$(@D) \
> +		-o $(@D)/protobuf-test $(PROTOBUF_TEST_PKGDIR)/protobuf-test.cpp \
> +		$(@D)/test.pb.cc $(TARGET_LDFLAGS) $$flags $(PROTOBUF_TEST_LDLIBS)

I don't really see the point of the flags variable here.

	$(TARGET_CXX) $(TARGET_CXXFLAGS) -std=c++17 -I$(@D) \
		-o $(@D)/protobuf-test \
		$(PROTOBUF_TEST_PKGDIR)/protobuf-test.cpp \
		$(@D)/test.pb.cc $(TARGET_LDFLAGS) \
		`$(PKG_CONFIG_HOST_BINARY) --cflags --libs protobuf-lite` \
		$(PROTOBUF_TEST_LDLIBS)

would work just as well.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
