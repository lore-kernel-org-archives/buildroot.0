Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7F0606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i85fBAo9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HHXKF2AE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5873E60B8C;
	Wed, 23 Dec 2026 21:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZpBl7R9WZgtV; Wed, 23 Dec 2026 21:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 607BD60B5E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061193;
	b=RmGxGgiiJI75bNhrxja/RNJlxI5ex+F3UiOwIrNSFc/BLrtQYl4jvEmVZnGeTyLzncwT
	 kuYvcIxJadDX/u2gsuX4lgOg9gnyGmQr415HIHpqdZUzlOZbRfrnDKPl/Jl0byYVwC6U4
	 hFGurotE7rZ8j+cmBBdxJCN0KwuCiKRY08i55C1qwN+0u1pjlmplblCilArybeyczOwKD
	 s8i83B3vWWJ3xSser7ir6SJX29K61uhMF5sWyJ+W3yvqL/wxQrtB1oqaLNCb7RE8OyYvT
	 VmYLXDIH1Sq5+55tEqX1heoyIRwsTEInAKpgPHOS5hvSAWvGrvEnazwxRomJh63Ikyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061193;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=m06SP0apyXBHOirUqqH6oKwSB1qxd+v9ZiFHkuOtmoA=;
	b=TPCMKLBPDbfi1bhwWLwuQ2wuuDCYhPjf3oBsh0MIOqgMY1ngvvN3/yvMlwzyMl96K0u+
	 lWoFJAOn3VGXt41+yIWyd3WYrCGIsEQBgsCf9bBR6GOESnfmvGJVmZQvM8cocv1xRjR3y
	 E6ML3GPDqOHve9PgMktk3fsCRNSq22g6r1Vdqpa/L+nc3dteBQynT5TMVVaOCqp5H9cUQ
	 6sjGYxOiQquqG0RQyzHJxXvk9z2acKXybTOypt/Xh+Np+7xXmDedrMgLMsPWWGBDAx3lD
	 0TtZGoofoEhbKS/NtxSDtq0E9Nqv+94K3v2ikbeMKCqy/ShaLoO5GjAFl4VoOdmjeCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061193;
	bh=m06SP0apyXBHOirUqqH6oKwSB1qxd+v9ZiFHkuOtmoA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i85fBAo9DTZRl9M755B5zDZNo3oIk47l2aguV92Tg1tA3UjVXJwDUF+WSqPnRCYfh
	 4gJYjG8tbqQ7nmxstv8bfey6NPMOUvarB0yEm9miTpfuAb8P6ipJuFNO3GrBaQbil8
	 o0G152xFBbTuSTk8PYhJ8LAdNjMk6shgRTWTumIOlmflVT/iLjITgtHyTUpoa1VMnK
	 YDs+ibg6sSKi9Ea0AtlllIO3kCGv3TR33Yqw9mH6eIJZkww0gebGETSSWCntUttj76
	 mDtcxgtF/xyEbmd9UNWi5UW+jpNHlTnbwQiyL2vYKarC/xsCQNcVkIOvXwWgg3EE0V
	 FdBQM/AAZaioQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 607BD60B5E;
	Wed, 23 Dec 2026 21:26:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D654C2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BC59640149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z_V4hOUiop71 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C9BF84011D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HHXKF2AE
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9BF84011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqoxSAbTFSE1gTqqxPhpO; Wed, 23 Dec 2026 22:26:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061184; bh=GShr2audzNtI5/CA/AGcnFEmAIcJsD3sWErIwI2KuUU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=HHXKF2AEkmwlRcxZACS8xhU9Pzd19M2mhb/+eFCJLCEqQNAM+jy/9UujwtLc75tuS
 jDQSTTN89BknkMrDgmU8OkUK8apSrSoMae4XLc48xq7QVLcIcx14v9jiB7KUHrGvdl
 nmcoQPfCWeVkp5cUpbw9zSM6IjpzwcpMlcxBoZSgP7KZcGVc8zo78083R7jlN9Zk8J
 2fhO0apIkMZi+sioRCrK+6AtpN53LYO0Cvw8W8piRk/B+mTMJiXA4FQdbYGXxYk4R7
 Vc8QnnDpWtM1cZDQb43wRJQAk9d6l0O1ANw5lccRDpuw2JgTuls4pGBAmqqRHdN2U3
 p+p40hPBJfwWw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261011195807.796661-2-thomas.perale@mind.be>
References: <20261011195807.796661-1-thomas.perale@mind.be>
 <20261011195807.796661-2-thomas.perale@mind.be>
Message-ID: <179806118442.1039469.16472913679660255817@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLHnA4QfbDxqPxB/bRyeYPu4sQ/oUqS/unBQ8PzgsZuwcoxFvDzwOCLYyKoYUkN6yC5N62k7BzMFNr/UE0efZzAtJh9qjkE0m9OALSad2JRoNkXVbpXp
 P8ln9S+o6VF4WhtTAJbi5hnfw1iFgBioAD5g6SEivgXCqWIVUlXphkvauOfnJUOKPaZqG+hHZ1GKx3xUeZU/TIvaJ179aM5E8zbJ5fWT4oQYmXJc/zbBE51B
 0TFByBGjECHuyQlsEqntXlz/Mv21pR1eAIbBx2Gbz5g=
Subject: Re: [Buildroot] [PATCH 2/2] utils/checkpackagelib: add test for
 broken symlink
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +        result = obj.before()

Both pytest cases pass, but calling before() directly bypasses the
decision in get_lib_from_filename(). BrokenSymlink.before() reports a
warning for every link it receives, including valid ones.

> +     '/proc/self/mounts',

I checked this with utils/check-package under package/. On a host with
procfs mounted this target exists and the checker emits no warning.
Could you use a missing absolute path inside the temporary directory and
exercise the dispatch too? A valid link as a negative control would
catch a regression in the other direction.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
