Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDA5606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qLqDX0kV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=rIw9U991
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 031EF80D1E;
	Mon, 14 Dec 2026 15:58:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ocBrhFsRKkyI; Mon, 14 Dec 2026 15:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D2EB280CFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263929;
	b=WaLZZygEOtmR6yfqUXK31t35XUg51Jo+JvvtbnG1Ub8QciLEqA6TcRByusSBFaTtz2fq
	 KOjzlxqd7rVP4A02NPn0REEDXN8frpKzgjt9tnq/MdcOnFQ4n4+fmeHvs0fcQfN8dhQZd
	 wna3tinNM/fJ5xwub0qr7X5sQOLNctaO6c776Pb9kWuKeWVxA6+uj/Fxhy9Y605WJxJj+
	 AiYK+g6XjoWsv5gteWsLmEPm6UCd4mWqu8WdCtwHxWQ/r3q5Bad8r0XFOiFg9bUypJ063
	 tCqm2bMea/X4dvP4A3c9Ix6E5ezu6xA7ftj1askoLMJ0jPodo1Otp5mcN42opEIiQWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=cGiCG7f5udTfX2bk3Ctgr04p4E45U6fII9bP7w9dbeg=;
	b=gy214HAu3w8FE2H4tm7mnn3Rgu9uCw+x6FG/5ppvq3UG/GYgR7JkF5TbcOhh+YOGXp98
	 IqeZsf5uSXA9TFwYVc28w+vumf62zE8o2PRsbWKPhTgXBmFoQgDhru69itcOrQmxVO81r
	 E5jjwfS86WwHBeJAMjgM+oQv57cUPCCq1Hvccx2PLQ7szm895315yrw2FxeKZ9jhKKZec
	 cVPNfcj5b5cRRqsKro/ddU8WkhEXUHtD3iiUk3W8+6XYkmXcK9y7qhWS2wUQS+ew/kgOD
	 +21QZRnXdFEgi+RNgkUbmVjG+B8wj4ipdR/PAsPc/HToaO1oa5/2FneUzxyMUUj+Tog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797263929;
	bh=cGiCG7f5udTfX2bk3Ctgr04p4E45U6fII9bP7w9dbeg=;
	h=From:To:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qLqDX0kV5ospu2BpUntfiPMiKWs3KL+m0cr3oeaTvmbk1zV+WOaCaeTOmWF6wfH6D
	 1iKEQoo9urgfbDBwKNraHtZTlJMvhEnHZkmgnOj2PEHfro8aRICwqVdRWhJOQ8JY29
	 x8M3ON1BO9igBiLGCtTaucSn6Nn1a2ey8ePyoyEr+n6CtRSN5kiyHtDePr3SrmGt+S
	 7zOTRNmT0CPeFxHnonJDhShmUsfgoxaoTXPei7L1meVvFCA2M7oBjJw/oP3ASb27bs
	 FZQiOEmVywihocSUyKBylsCJD+TdenrZutdX1hinNLDgnZnbJWpQigUmNoKb2L9WRl
	 bLwYyV6918HHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2EB280CFE;
	Mon, 14 Dec 2026 15:58:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B99AD3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:58:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D9C3406BC
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:58:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XjbBZdHj38f4 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 15:58:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B8C7406A2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=rIw9U991
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6B8C7406A2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:58:46 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=rIw9U991RLgqqRxuB4tyTc6XK27jHQIdP1DS0a9p3LVsUSkGVExW82z8j5BLDEJmBjLGI2WtEASigCDg5sQIoHVUoj7gV9sqho4/00Ex+aHtcdamAH3+QKz7/OfJHY3p6ozI7x+jl7SNgE491aGRlSeSvmbNXk+/0xNvYi66CNfi4zhOtKFTCV/w2JJQUsvzjSs0t0MgpieNFaFgkSRc7Hj4B/sLNsQFZH9uiZzKqv2ajvpYkq7/wVD7XGvpRN9oajbZ9mQ/O3akjIXkkvjAhVFVe5Ch6Es0a85IpwPeEGuF53mSf0XvlU0KxueVLgpREq6Y35NIIHMUudv13vBuBQ==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=h3Ci0wyvayFHuQwJ9Wgw+guoDGEsD8P+Uz51AxxJNAA=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -225404854; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 15:58:44 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xd8Rn-00000001vmv-1kqN;
 Mon, 14 Dec 2026 16:58:43 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Yegor Yefremov via buildroot <buildroot@buildroot.org>
In-Reply-To: <20261214131044.2930997-1-yegorslists@googlemail.com> (Yegor
 Yefremov via buildroot's message of "Mon, 14 Dec 2026 14:10:44 +0100")
References: <20261214131044.2930997-1-yegorslists@googlemail.com>
Date: Mon, 14 Dec 2026 16:58:43 +0100
Message-ID: <87mrq76eh8.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/cannelloni: security bump to
 version 2.1.3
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

>>>>> "Yegor" == Yegor Yefremov via buildroot <buildroot@buildroot.org> writes:

 > For change log, see:
 > https://github.com/mguentner/cannelloni/releases/tag/v2.1.3

 > 2.1.2 fixed CVE-2026-37539 (an out-of-bounds write via a crafted CAN
 > frame length) in the UDP/SCTP parser only. The TCP decoder still took
 > the length byte from the peer without a bound, so a TCP peer could send
 > a length up to 127 and make decodeFrame() write past the 64 bytes of
 > canfd_frame.data. 2.1.3 adds the same CANFD_MAX_DLEN check there.

 > There are no other code changes in 2.1.2..2.1.3.

 > Assisted-by: Claude:claude-opus-5-5
 > Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Committed, thanks.

> ---
 >  package/cannelloni/cannelloni.hash | 2 +-
 >  package/cannelloni/cannelloni.mk   | 2 +-
 >  2 files changed, 2 insertions(+), 2 deletions(-)

 > diff --git a/package/cannelloni/cannelloni.hash b/package/cannelloni/cannelloni.hash
 > index 6b45d497e4..6d430aef26 100644
 > --- a/package/cannelloni/cannelloni.hash
 > +++ b/package/cannelloni/cannelloni.hash
 > @@ -1,3 +1,3 @@
 >  # Locally computed
 > -sha256  c704707f7dd9f1ed64e9195097809f8882c03b1fa0a79864b8e3bf286521e3d7  cannelloni-2.1.2.tar.gz
 > +sha256  26835c1ba7ff2f7267ade2652400ca49c1615fdd13e42b1f8c3ac4c33c4ac683  cannelloni-2.1.3.tar.gz
 >  sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  gpl-2.0.txt
 > diff --git a/package/cannelloni/cannelloni.mk b/package/cannelloni/cannelloni.mk
 > index 2e6a61545e..9f9d69f90a 100644
 > --- a/package/cannelloni/cannelloni.mk
 > +++ b/package/cannelloni/cannelloni.mk
 > @@ -4,7 +4,7 @@
 >  #
 >  ################################################################################
 
 > -CANNELLONI_VERSION = 2.1.2
 > +CANNELLONI_VERSION = 2.1.3
 >  CANNELLONI_SITE = $(call github,mguentner,cannelloni,v$(CANNELLONI_VERSION))
 >  CANNELLONI_LICENSE = GPL-2.0
 >  CANNELLONI_LICENSE_FILES = gpl-2.0.txt
 > -- 

 > 2.34.1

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
