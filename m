Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78536606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 15:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=snzrBVFF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4FB92606F0;
	Tue, 29 Dec 2026 15:36:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ylMs4Gc0t7xP; Tue, 29 Dec 2026 15:36:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6FCF5606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558580;
	b=PCs4r/suVUqPXEwIj6Kk2z0aIWnRfW8Rl5j5V/Wi1xnrZ2rFZTECBE9an6kISAmBYz92
	 CWu9vWEes9wJQdCTPXe9RwyRRkzslmbow+C/9s1vBM0aE045zG1RUw0JfPUz7QvXv8laW
	 XrMsCP+Rt4DixTRE54OkrHbP9cpBbEhStXLt/QCjzrMU2wZ6xUEZ5hCGcfLSoMJryOaSn
	 9rrdi/SFv+EWPnfqGTYyMRoLjYjIYf40wXguVTwlvuacgqKvaqFHUBAOFPcuH1JYSroKa
	 RoidXpg6KGaneF4Jx76R/WBDprrF2eZzsp9SpZ+Ta6XdhsZSMqoUPgVpaDphScnZN0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6U4YDb+FLwtAXQzg0rDzmKuOW/SsidEJ9T6v6SmkcsY=;
	b=NaVRZOVcOnn5B9DoFH15gFLsuZVKWMIAnuB307AZCgc+P1HNOTxW/5lyfNoMGI5KACKZ
	 RqXmkunmNlAdVhEv01WvmqTRjerrYSTp6wmNRg6dijrj8gdZgLwqGkC0IMN6B8iihsS7V
	 oeFjzCyvmYYD8KJbyvDUkwZ+EPTKV6KA/qZr7ud/MAQnvs4e232gQFnF789mwbMlbBdMm
	 ozka+hEGREQSPMJSL4tJMUSwKuh2z29ygbjeejsJcuHrFhBoWL2s3NKmOyA33+VPAO+O/
	 tUbKziAi7r5NsnRuiGQ2AeIEBTmXhtUWHeCZVNIBoXW8x1iBfGu90sgBXI2wIQbd9kQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798558580;
	bh=6U4YDb+FLwtAXQzg0rDzmKuOW/SsidEJ9T6v6SmkcsY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=snzrBVFFwOLGNJKJeHFxm7LaqKiBqErlv0/n05szPeUVmYNMU0JZCXu3l0CIOzuRr
	 fRQ+dD5sqvNV31uUfXR1w01nmWo8hvbAzbLnzhOXV0XraKZsjCYZTNOWBRMOPVJJIB
	 dBmRGwtVE7U6jElT+Ht1FbsCJUtfQXtsT95sv7wButb8fcxZm80Nino+Kjdnwx3ZX2
	 pzo+IB4evohvaX7Ebb0OhE4Kn0G9whnvjpB4duSb9FewMLyH/6V1VaNoPKaVVJAMOE
	 I7wiWRpst/iiBVLiqIr/Rl5kIHOeXn8EO40sNTwfEGqiLPVhIvZPESo9V3t8z5X6jg
	 vn98cM8Vf/xvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6FCF5606F1;
	Tue, 29 Dec 2026 15:36:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BDF30B6A
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:36:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ACFD84015C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:36:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uN0Z_V9Ge07E for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 15:36:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DADB140198
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DADB140198
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:36:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F1D7F1A1C9C;
 Tue, 29 Dec 2026 15:36:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B832D60772;
 Tue, 29 Dec 2026 15:36:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3692B11550051; Tue, 29 Dec 2026 16:36:12 +0100 (CET)
Date: Tue, 29 Dec 2026 16:36:12 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>, 
 Thomas Perale <thomas.perale@mind.be>
Message-ID: <azPTV5jWXbR6HZSA@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <ayxAtmdLrVpTB6GH@windsurf>
 <179819686951.2501686.2119598811981035924@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179819686951.2501686.2119598811981035924@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/10] package/haproxy: fix build with -Og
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 12:07:49PM +0100, Giulio Benetti wrote:
> Hello Thomas,
> 
> > Is it possible to unbundle xxhash, or haproxy doesn't allow that?
> 
> HAProxy has no option for it. include/haproxy/xxhash.h defines
> XXH_INLINE_ALL and includes its own import/xxhash.h, so everything is
> compiled inline and libxxhash is never linked. Unbundling would need a
> patch and would only replace the header.

OK.

> > (Also: curious to understand why this problem isn't affecting our
> > standalone package/xxhash package)
> 
> xxhash.mk already passes -DXXH_NO_INLINE_HINTS, since 94b66fb49cd5
> ("package/xxhash: set XXH_NO_INLINE_HINTS").

Aah, I had somehow missed that, sorry, and thanks for your answer!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
