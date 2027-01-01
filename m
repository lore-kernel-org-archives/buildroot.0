Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8C2606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XOMIIQa0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 421706074F;
	Fri,  1 Jan 2027 16:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WvKDkKPHHdms; Fri,  1 Jan 2027 16:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6995D6088F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798821600;
	b=S1c165mmdBS5q8JVhK3vuOM3Fa+ayhQappgNcg2amE6VaNqhKxhuym0vntKhAAIvJGMj
	 1PqZ6+u0tYGzP01z+RzBKlaA8A7zVNnyVvpgr81wClSBc7iFSaqyhHKuN+khNa9ssL0Sb
	 LzVSnOWIKl8NdAVxBbAtBPEX0YY5nAumanlhRzacral+rtgMPT1sjnzEcupyWDW0ryWiq
	 21g03bNoOCijJJI941AKm1I4J7nHNsfORXnJqIax89tFxY+WSH7GZMSFcztvS9vM+32QS
	 3Ta+Y0GzfZ7bhgdM+hCaPRlsDzIOzX02QRtMZ+tioL1s7h8t7wI/1nd3uJCjN8+JJFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eIUuefXvRBvI+Peou7pOjj2QTv3RYa31zWBpg7+X+Ks=;
	b=Yn9HQRHNUN9FDvbgPMo8Xsl1yIecJrZMHY71rviUdOl6m3khh+4XDDTAWtyD1r9tMgk8
	 g9ZdToZUjW5bLJRGZmllxW5ecbyjrdD/ogojVxZJmmxdJWZqpLPRU70MccyFlHa5If3ak
	 Cx1Xz2sRcIXc31NWKkM2vRhatdzx+O8ueVTQGEkeX13cT3WgBXny22y2sAb3GZ8BrgoS1
	 0Ryz+9zltSvvih+U8wypZ+ETpNZQzil+2Z725tqWYRDLPa64ZiKCejPVGJUM9lhHAmfKA
	 Epbt45V+jqVHhKhTIIMVqZFBBgrxfCBEbxk6UfUgLHQc0kh71aMrEBV/vMgcpWgyqTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798821600;
	bh=eIUuefXvRBvI+Peou7pOjj2QTv3RYa31zWBpg7+X+Ks=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=XOMIIQa0cthLKIAP8akvOjIoGFklQtakq9hMHF6uCSygqAr1i0N5Hc2GV09s9vIBL
	 4qjPXrk0fhpPNqhB+hiIRmv7tZGGkUaq+8xOtRa6c7kskjqeFrPlaNyrIB3P5fUhNc
	 nt181AUdk4VoC7cHEm3A/mbRzIPo/nCYTlsofQ7bjMPP16DuvZKgrXABTSt8+8FIgG
	 MWKLVJwR5WDaLZ5jPOveKXpgqwjI700pWoaF1T+e+2Ujk7tSnZFd5c0BS1vvX/JCZs
	 EE+PUuoSrqRTDoeh17UIIFriDszB3lQS9ovO3JJMvUsCEuu15QxtGee0qP8v+v4oAZ
	 Rgw3IAh/691FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6995D6088F;
	Fri,  1 Jan 2027 16:40:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BAA1E106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:39:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B7819402A9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:39:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wR-QnWO9ysoa for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C8BE440076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C8BE440076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:39:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 796B61A03BB
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:39:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 40BB7608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:39:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C0A1211550051
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 17:39:54 +0100 (CET)
Date: Fri, 1 Jan 2027 17:39:53 +0100
To: buildroot@buildroot.org
Message-ID: <azfWwcQPFd5B8Cwy@windsurf>
References: <20270101162920.1284748-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101162920.1284748-1-thomas.petazzoni@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/2] Fix some cdrkit issue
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

On Fri, Jan 01, 2027 at 05:29:16PM +0100, Thomas Petazzoni via buildroot wrote:

> Thomas Petazzoni (2):
>   package/libcap: detect when -latomic is needed
>   package/nodejs: security bump to v22.24.0

Please ignore, I messed up my git format patch. I'll send a v2 shortly.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
