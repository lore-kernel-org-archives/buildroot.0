Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3C8606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E6rdLDpK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 412B660B3E;
	Thu, 24 Dec 2026 09:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0-X0pojlAKH; Thu, 24 Dec 2026 09:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 424C7606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798105193;
	b=KBmkPOPi5nAJcSXG4ACHISzhc8xrm0Wbq5S4iZjQ5sxAYAvkVaP9/Je3yqyly3iIttiP
	 YCpJfh5OPQac/MmcZk3+qB48i/ohSAhDirWhm1udfG0E4Lg/MWIKcc151mgwD2yKeCZIH
	 dGls+BT7BN0Bpv3M5frrD1CTb92t3bhAFSdBBPJW4RaMGPMzl5MYp9R5ZKBJ/cXqQP8cg
	 TOgieCmSExbGTbFbT1RRpcHdicWIwrKnug3nAiAa2YfPDZbWglbyI2c9aF6DqD/3CP+5x
	 eeQj15GZXuWfNHi6Rmgio/joY6WpYRbA2qqWf16E6G6g78zQz56SXLwPBkFMtFspsow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798105193;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2WfMM9vQkxa9tONFPYVwSdUSkwNIbFLxKIOnqMOxRGU=;
	b=ltsdPc2aLWvkB/kI+DgIdRxvb7SRblUbazI44j+EJz2df6v4qINuPfTZcYK8hFOTCCxR
	 5X9uFEMidlNOh3lNeLs8fk0v/ak+RCRnl1dnN+h6VjzWucIpuziWpZb8B24bdonkYbUi/
	 uIPQy3oxlBxGIo+90cD9L1oHpC1T844M8q9j+yxoEK8PRrBVoVAUtlg+M+TAe6YU8MntI
	 r35XUaCOyUlb+ErJ1M8qIl6DTJpGLk6AtbtmTEaXjcto/NgzoYbyYNQ9gBQ0kNLEPOG2D
	 QKoWRDSs4xs/oKCmZs1ALxLjaVpF8OSUssmRTRyupj+F0CAuFTRR2I7nj7Aoj48xoWg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798105193;
	bh=2WfMM9vQkxa9tONFPYVwSdUSkwNIbFLxKIOnqMOxRGU=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=E6rdLDpKdEuUat94sPdl1rUsIqJuZsvTxLBg4GYpF2qKqpc/rY5HPmNbea3/KOYW5
	 QpqT3O2oEBSlvkZ0tsSollBVhhDcqRYUBjofHhnR80IfxiVHYL5nPpRtCLrxld7nJj
	 uq4dvuCz3aunzZQZLyEoKbYpeak2qXrhw5PBRQ41WnZz3/G0ScmtyoPqlsXcBI7dlI
	 Yw4BCXHVK4ojRWUScZ57lu4ClDIC89m+cwenMEDCjLI8Im+t1GosXykHR8lI+onxTw
	 Mui9ZBVP9z1BeIRAcUq/Ey0wgcX7ciLMONgOtBqtcKk+CYgZUFVUyHXuV1SmNxK1Fd
	 zBRiYUR9Oshng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 424C7606E5;
	Thu, 24 Dec 2026 09:39:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E89D6C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:39:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C048400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KM0Bi7V3Tx1u for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:39:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 89E5F4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 89E5F4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:39:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7A54A1A1B1F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:39:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 49B6A604ED;
 Thu, 24 Dec 2026 09:39:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 24A07103C0F75; Thu, 24 Dec 2026 10:39:46 +0100 (CET)
Date: Thu, 24 Dec 2026 10:39:46 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ayznwZ6Sob3reS-B@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <daa0356ad75d7b1ebf69bcd27573653f3412794c.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <daa0356ad75d7b1ebf69bcd27573653f3412794c.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 06/10] package/libpjsip: fix build with
 uClibc LinuxThreads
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
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

uClibc topic, so I've added Waldemar in Cc.

On Wed, Dec 23, 2026 at 10:51:44PM +0100, Giulio Benetti wrote:
> uClibc-ng defines _POSIX_BARRIERS for LinuxThreads but does not
> implement pthread_barrier_init(), pthread_barrier_wait() or
> pthread_barrier_destroy().
> 
> Use PJLIB's existing condition variable fallback for LinuxThreads.
> Continue to use native barriers with NPTL.
> 
> Fixes:
> https://autobuild.buildroot.org/results/602b7680012b547a3456021762f355f2307c5624
> 
> Fixes: a266be923f5a ("package/libpjsip: security bump version to 2.16")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

On this one, I'm going to disagree with the assessment of the AI, and
I believe upstream should discard your patch.

Indeed, I believe it's a bug for uClibc-ng to define _POSIX_BARRIERS
without actually implementing barriers. According to
https://man7.org/linux/man-pages/man7/posixoptions.7.html:

   BAR - _POSIX_BARRIERS - _SC_BARRIERS
       This option implies the _POSIX_THREADS and
       _POSIX_THREAD_SAFE_FUNCTIONS options.  The following functions are
       present:

           pthread_barrier_destroy()
           pthread_barrier_init()
           pthread_barrier_wait()
           pthread_barrierattr_destroy()
           pthread_barrierattr_init()

So my understanding is that _POSIX_BARRIERS shouldn't be defined by
uClibc-ng when LinuxThreads is used.

What we can do is:

1. Fix uClibc-ng

2. Take your patch for pjsip as a temporary measure, with an Upstream:
   tag that somehow tells us to drop the patch when uClibc-ng is
   updated

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
