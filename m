Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3499606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fCeW7cAz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8442B40782;
	Fri,  1 Jan 2027 18:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nfEdhFFtlWbF; Fri,  1 Jan 2027 18:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 934224071C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827991;
	b=V6FWloYPgq2qkDA6ZiqaiipvnPRx8XE3onRuHoZbmP2nnVRgHuCVJMIArow7GCIr3jQI
	 /9HA0qye2A00B+IS3iZqKov0HZJ9+/mON7hBPMGVPUE3ZtaGneHLkWCqYqJsABOIdHxq6
	 1nnb5WS/l8Aycs15+WYcAZXD1jym/64dxltlFaj6/+2b2ZHetfUWfaBNIrs7H4Z0yyLZo
	 XUCMW0kH/BQr8gJI8uLPjWhqKfZv+HaP1mywpqm8v6bjBQD6Lako6Gj7yfHqitpTi3uhO
	 3BwhShGqyndNg/FcNnfnvroxcjyipNsjjoKUW80CuXQNMpoUPNSG9rrw9vAkbjo41QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9COAsd2EYSsz4Q1kBjTawK36KXWpPWVQrVCucbOJiEo=;
	b=GFHT9b6iNqjQ5XTvIlxCjUulTGhVtZczsEhDyLYW/zN4FW5F/Dtsz3BEUQ4QMc0ktDWc
	 UneVfev1jW7idPzpZG3PXqdQ0CA8rNoWD/gDItdijmHd+B8JvLtl6lWxsHvEpHx51j8LD
	 FCvn+6vydIkudDUE5j1clFQ3tAONVZqwLRYRwX6cPwxBAS9P3Eh3r8AD9NKsLo3vtC9ir
	 yc+TqAYvn8xRlFSP84YmPqzw2LlkpidXIa+CN3DQxz16TzEC24kMVEp+rbCrvZrfzkQDt
	 gsBFnGraUsMru2HKPC+anhcX5wx3XtuMbyelSe2nVA4RMJZWAbDPhaGbtLp1FSiOWvg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827991;
	bh=9COAsd2EYSsz4Q1kBjTawK36KXWpPWVQrVCucbOJiEo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fCeW7cAzQc011vs5q9HSKZ2lqpNEnVOnQa4wE1S/9UiTIjhSCLp0IIXG6IQcQyOBg
	 Af3cGWvSNxtRaY4isLCO47Zl5fap0MRbAzx6thsiwS1JJ5c3l2DHE5jwSJPpytd5Eu
	 GW+pSIP4au8uFjrKVnxk+yJVvbXW9UeI6xmVtP2KhZBEY4dhzHSwEHtyKuKYrclDl2
	 fzATEEJu+hta6GYJJQaNXrnrR8BdkPL5m4qLbnHCF3UerLAas3Te0PuTGrKT4GGthb
	 hj3+JPrn9QPgNt3m9JiSiXS/kjbq73BL1CG8GCAwLOAT1ZSOogJouCvJ7VoEk9uOis
	 syjCwXRfsvSfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 934224071C;
	Fri,  1 Jan 2027 18:26:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D2D3D2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:26:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 217024071C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RPLlZ6nnmnug for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:26:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 375E940713
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 375E940713
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:26:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 139B44E4051C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:26:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CE5E8608D0;
 Fri,  1 Jan 2027 18:26:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B057E11550051; Fri, 01 Jan 2027 19:26:25 +0100 (CET)
Date: Fri, 1 Jan 2027 19:26:25 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Alex Michel <alex.michel@wiedemann-group.com>
Message-ID: <azfvo7RTHKvrcV5C@windsurf>
References: <20261222083950.198742-15-giulio.benetti@benettiengineering.com>
 <20261231151626.2497602-5-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231151626.2497602-5-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/libzenoh-pico: fix debug build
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 04:16:26PM +0100, Giulio Benetti wrote:

> Which warnings GCC gives depends on its version and on the
> optimization level, so remove -Werror. Adding -Wno-error to
> CMAKE_C_FLAGS does not work, because zenoh-pico adds its -Werror after
> it.

I'm going to be annoying but I believe this should be fixed upstream:
we should always be able to override the flags passed by the build
system.

> Upstream uses -O0 for debug builds, where GCC does not give these
> warnings. We see them since we dropped -O0, which is in 2025.02.x too.

Sorry but I fail to parse this last sentence :/

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
