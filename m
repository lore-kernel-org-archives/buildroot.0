Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E5D606A32F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EScSOkhs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=exjbTSNU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D42B06067A;
	Sat,  5 Dec 2026 09:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ry_V455EChW2; Sat,  5 Dec 2026 09:58:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D76586066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796464695;
	b=Z6j4EXhCp7vN6l5aWVIrNX+i2HNftocCa/F386viUw7OkCuhhZH2bbXFGkifB2cNovSG
	 bI9EWm73+sSszzPNt0L71yu3NpMNaFBGWpQ/DeotzDfHcmndV7x7NYRDcbn/pBFK7g2Dk
	 aZL60BYEKD8LXVIo67JePOlAW4e06IyniJVxdHl0SbFWNL8wBAJk6YjD9JOBXXDY0AG5W
	 84sumi57eTlfcGqnrLQ4LgH363ZjJsvyy/6UvSWfANVkaOf3D0Gt8uYDNgx+nYo2Z10Si
	 VHRZcySv0Wg7qo39zok89nnhe8yczs5IOA9VhKRo1W9dND1smigR7ntuDsl/tXRBXYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PxJL9Uxs41W82Ai2heDMjDtRWZTuVMk0G/yt0W1IeBQ=;
	b=DB5DtKlJfxN91Dd5z5oAGAHTxtZ3itPEbUkSjMxaTxLWibvV6+ogTzV5M2royO0mczvX
	 mIgo0KITgDpo8xWBm+tzDrolUCYwM9qES94rL8un8CMgoUYWb+YseUpdHNoCl55v/WLev
	 eHHH+kt6ARaBKrm2AP7Qn4u3nzDofAA9nwBEaWm95pFxn6z4T16xlkf7n8lX9W1etYyAf
	 I5Ulci7d2hD8whge27xgvUhk/1OeGH/ZvBq/eMIe2vUmewgD4JXIQTkbyPBiv6EJlqk4/
	 TXPkdePuspYL80FUxZ+tqtONEDmWTbpF7iogrHwbDf72XuACbVU8f9kDQvuzlW1IQ4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796464694;
	bh=PxJL9Uxs41W82Ai2heDMjDtRWZTuVMk0G/yt0W1IeBQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EScSOkhsbmAyKQ1zJI0a9Ix4iuGZreUmD9ooxGug4xIN3WaCoElFVBoo1o9ikcno+
	 h+1Cb29h3OcNcfPBU9g6RjNYpxcOpqahOUlrJmkGS++Ug8HJqiQzZpTnVavl6kKwLv
	 K2oOGHZhuQAePt+BAwTbzWTdc7xfX5Tb6NfIrpt8vBFv4cggtOB/EUdhi/s3ZhmQ4f
	 We+wztt8U1YiRIjH97kQkwh8dgHOSEziAeNeVQRV2+f61WrHo0A3Ko8GxGmVyySDmo
	 mESvLOnCx/5DYrLXaUa34jh3kIaVwdYVvY/G0/LmNOxU2ifovYnK0UCsIePRli2MaF
	 j28+kIvn1t5ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D76586066C;
	Sat,  5 Dec 2026 09:58:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 893B42C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:58:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B3B640DA6
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tzJXhFAgJMfX for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 856B940D9D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=exjbTSNU
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 856B940D9D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:58:12 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=exjbTSNUBPuNmJxgyYRMhBCbEVK1CZlGuh2weL374pSj9r1ldJs+VMVnMSbAk++wKx2pxACIK1SyI5K4KswjvdYZvRemzH4O+gBY2kjfUAcgFWfwsXN6o9pMuE6lHbbHn+pV8ZQRWhgjknY8KHQ+g0Qe1XNSilzINCSqnyJRJKnItaD09M5Lgp8erH/TMx9fBXgyKr7XVrWVEOdHDCAkjnONxx9kY0qj8TFLuKi+580ODZ/Q0a2OmblpuLW4c5RpeK/45p2ILCQc9Bpkgvhe/FZ6VoGHI6NOOXO1YzYFKVzDOHSok/Vhl1PEwUkW9wyLNUKPRuw9RsmSJ88Ln7z8EQ==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=wBVzIEIXZI0ro6E1fZ+KvFmJ4KKyKSvrA2ays98xsEo=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 521477316; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 09:58:08 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmWs-0000000B55e-3pYO;
 Sat, 05 Dec 2026 10:58:06 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Will Newton <will.newton@gmail.com>
In-Reply-To: <20261205091008.24818-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sat, 5 Dec 2026 10:10:08 +0100")
References: <20261205091008.24818-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 10:58:06 +0100
Message-ID: <87jylojbgx.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/libmicrohttpd: bump to version
 1.0.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Changelog since 1.0.10:
 > Thu Nov 19 11:50:38 PM CET 2026
 >     Fix hang until timeout when epoll() would return exactly
 >     a full batch of events. Optimize header parsing, resulting
 >     in non-trivial speed-up for request handling. Both
 >     issues reported and fixed by Ken Zangelin, thanks a lot!
 >     Releasing GNU libmicrohttpd 1.0.11. -CG

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/fea618d5841ce7f11c329dc103750be3b64bcf0d

Committed, thanks.


 >  package/libmicrohttpd/libmicrohttpd.hash | 2 +-
 >  package/libmicrohttpd/libmicrohttpd.mk   | 2 +-
 >  2 files changed, 2 insertions(+), 2 deletions(-)

 > diff --git a/package/libmicrohttpd/libmicrohttpd.hash b/package/libmicrohttpd/libmicrohttpd.hash
 > index 2515518996..4c16b8b1fa 100644
 > --- a/package/libmicrohttpd/libmicrohttpd.hash
 > +++ b/package/libmicrohttpd/libmicrohttpd.hash
 > @@ -1,3 +1,3 @@
 >  # Locally calculated
 > -sha256  04bfe8ef75db7d629a33de767599765cecadc56274a39822d5d081030d577685  libmicrohttpd-1.0.10.tar.gz
 > +sha256  f227a044b75688e449b58ddedf0582255cc562899ff69f173a8ef76439744b4e  libmicrohttpd-1.0.11.tar.gz
 >  sha256  7399547209438c93f9b90297954698773d4846cea44cde5ca982c84c45952a3b  COPYING
 > diff --git a/package/libmicrohttpd/libmicrohttpd.mk b/package/libmicrohttpd/libmicrohttpd.mk
 > index 8756adb4c6..bd1bc3c263 100644
 > --- a/package/libmicrohttpd/libmicrohttpd.mk
 > +++ b/package/libmicrohttpd/libmicrohttpd.mk
 > @@ -4,7 +4,7 @@
 >  #
 >  ################################################################################
 
 > -LIBMICROHTTPD_VERSION = 1.0.10
 > +LIBMICROHTTPD_VERSION = 1.0.11
 >  LIBMICROHTTPD_SITE = $(BR2_GNU_MIRROR)/libmicrohttpd
 >  LIBMICROHTTPD_LICENSE_FILES = COPYING
 >  LIBMICROHTTPD_CPE_ID_VENDOR = gnu
 > -- 

 > 2.53.0

 > _______________________________________________
 > buildroot mailing list
 > buildroot@buildroot.org
 > https://lists.buildroot.org/mailman/listinfo/buildroot


-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
