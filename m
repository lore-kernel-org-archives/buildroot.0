Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37232606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hAXVA8Gt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZktPhtDy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F321160B54;
	Wed, 23 Dec 2026 21:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ciu7kgiRhKho; Wed, 23 Dec 2026 21:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 16FFE60B65
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061191;
	b=k8qwRApnrYmAGyUQaqjNwrLsvXe1p5ECrnJLqqWD281lMd+lqrrY9SwbOxWHyH/8B8gM
	 8XOICnUjwxvD65VlDUMfFVQsGINGxuOu+cBzQVb0DaD7HU7Hle251zdmS8yvhpo7yBBIR
	 lwezLesjRsMP2kwe+eXpGDYdwxGMFzGZ+8QZJxP1ef0dWafOr+HB0koefms/sq3B6O4Pl
	 8x7kQQTbQGde3OdUPmSLbcX3OxSZ5hRU7iRFcqcKo3mXUfGttYtrYYtRNSKRbhzuHq4Lz
	 JCCtbkRgvTyypfGJnSMWEgWdFyUAQEbyrcxkIRvTOfKRKc7ZUjNoZLYr2LbRt7B+98w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=umMyLWGqpo9ADB2jqfpkEgScC8K58EloPaamelptTVk=;
	b=dtUEiFd6b7ec+7f9vSxpY++8sfcU6xY+EwXr90erELKRacxFTDdgRDhhOFwaC45+MVpT
	 gM8+6M7BCIkfZs3gPxMOtJ8cwDmvgLUmS+FgrSZ6qkIt25rXpTNr+nYTbnC/2+tZBMcW6
	 Awez8wFIdVC45e+3B5QokpCQ6JtObCmBQslGYLCcGik+vyujyJh3lsSMdQ/w0kPx76Y/r
	 5BYjzh6vCJohWjoLTDIJ7wJy4uHt5pvnkbvNnBOW81f6G5zbMePnrUMlFJ30wkbuwYTYy
	 w+uiVw/v2z8zzjhZy2HD2uPV0hu16CxqOg9rHsiq60Vh9oWoEmVi1G1ZVpDUW0AJ27A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061191;
	bh=umMyLWGqpo9ADB2jqfpkEgScC8K58EloPaamelptTVk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hAXVA8GtZYA2+nn2io7nebvKBe1YiV5/IwUi52qEYXWWX0UE+BaNdai617mHIN1L6
	 y4LTL4ctjWRqoliTMvMVo2uEjiBJtyskjsrENx1jgti3kF22P0/UOogoROhNBVueUr
	 gU7AgBosD919vRbeUk83hNinCE6y/1nKfBc6dwJJSnQbvy4ZPCNZSOl4yNJ27ncxbF
	 gs1f3Mih0Y6Rd4ob+9I0tfKRH/EotAvY7Lou3yM56PCqzuRUxFb6dr8Zq2er/FOix2
	 yo9A1r7LDYn2AfZxqLDC9fsYm9E+uARZ8Pg7pDYWstRsVEre6mZIwhDjmK5aqY/up0
	 /FedOAObwSmUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16FFE60B65;
	Wed, 23 Dec 2026 21:26:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 827543C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 800D680F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1W6pXkO5mffr for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7A5D380F55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ZktPhtDy
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7A5D380F55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqoxSAbTFSE1gTqqxPhpJ; Wed, 23 Dec 2026 22:26:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061184; bh=5n/7XQRQ+7Ci048OFWD5CQnVfBqKbv23F8U5HDxQY5k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ZktPhtDyyxDIEbFp/57Me0G7/vJcpfWACt0tTkxNUP4oHE0Jj635Ppqv+UnE3DE1B
 TusNrtPGSwFasnDrKrImRtk6EzOZngQnCZXioLfNKS9YdnSsS0yBLG2tTpMqV+FIXb
 4n9+hkMTEUGjxBHI+eJqEuwWzLkOcigdj8vVUBbw2S2wzbcKt2X+R68PuUNTmAoeFb
 Hm7umr4xTL67PCoqnYSp/jHkPjw/VqJ7lpvOv3pLb64M3DH/rQ5NGUt5zN6hTtZtj5
 pJqTKUjYRUp7ilKREwO5cMBNi/EtILyqZ7n38TFKijHg2PuB6TWXHu1ERb37pK4x8h
 VPi2sYE/Ib9fA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261011195807.796661-1-thomas.perale@mind.be>
References: <20261011195807.796661-1-thomas.perale@mind.be>
Message-ID: <179806118409.1039469.14920350659917140997@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLHnA4QfbDxqPxB/bRyeYPu4sQ/oUqS/unBQ8PzgsZuwcoxFvDzwOCLYyKoYUkN6yC5N62k7BzMFNr/UE0efZzAtJh9qjkE0m9OALSad2JRoNkXVbpXp
 P8ln9S+o6VF4WhtTAJbi5hnfw1iFgBioAD5g6SEivgXCqWIVUlXphkvauOfnJUOKPaZqG+hHZ1GKx3xUeZU/TIvaJ179aM5E8zbJ5fWT4oQYmXJc/zbBE51B
 0TFByBGjECHuyQlsEqntXlz/Mv21pR1eAIbBx2Gbz5g=
Subject: Re: [Buildroot] [PATCH 1/2] utils/check-package: support catching
 broken symlinks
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +    if os.path.islink(fname) and not os.path.exists(fname):
> +        return checkpackagelib.lib_symlink

I tried a dangling relative link under package/ and got the expected
warning. I also verified that --ignore-list=.checkpackageignore
suppresses the warning for the OpenRC var/tmp link. A link to
/proc/self/mounts is considered valid when that path exists on the build
host. That matters for the absolute-link example in 2/2. Could you
document how absolute target paths are treated?

> +class BrokenSymlink(_CheckFunction):

Please fix the flake8 errors in lib_symlink.py. I get E302 at line 5 and
E128 at line 13.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
