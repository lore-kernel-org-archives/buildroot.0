Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A531C606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LWxo4R+b;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=QE7xYJcd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5DE0F409E2;
	Sun, 13 Dec 2026 21:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4iQVQoBsUJn; Sun, 13 Dec 2026 21:44:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B32A40748
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797198262;
	b=Fy/hfOIu2Gr5qAiJqyA/Jwy4lHvgMlwEA95e4unvbzTcYgG+4tarXFO7ytl41DxYRDQA
	 Io5ajj7i+pVSdzumtRsFZvrF6vQX6RNvK84TkYRc/Ux4/V5ipT5vX4Mspz4q7VpqTfBHZ
	 SvEbOFZ0dVhYq0F83GpAUdxF2CvFNE0oRPC4WFByvrw02AcgkDQRGAEYWLgp1XKnSyC17
	 8gYl59b8wCRAHrAZBROoVD5UVvY2obfOuWur89dXB+FW5jaLTu/Gg2XILD5qWH0iwHkJX
	 3UoYcUmPePpm2K3gcKwzB1SE1VPnQEg61VNlNen6PBq/M14nyXU29ca/SRzlrf5S9Sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198262;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iGFuHYHqiE0OPZTST22/EA00djDK5GgglklYjXk5v6o=;
	b=MyVJlWsy/IFPBdycGKB9qvFdHVPgpDGc66RIm0GrTyZrXBPLOjigS6fAAubdjo0U6rRv
	 h7iEvV70rWYRXcRYWShVBhy3oFmtnS+4Til7ZR2csXf5VviShNhGTLVWVUc4z3yWnkthX
	 Ka5lND6hOmTqb4yLlho43AR5HnIapRdmGPGqMZo1xvb1oUqg4ksjXYDqQa5bzPcHUTcbX
	 jQoSUOEeklNe+0X3r6CkIpzcQGascfdEgFnmmxcVY8xyfELOz3zr3Lk3UerB48pVGdMkQ
	 LpfyhxJ3o4Q/uMnSaSvoCzhQZHipdy3m+fX5Mj+lWb/WRFvr7bJyQnm7WAS/GSMZpNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797198262;
	bh=iGFuHYHqiE0OPZTST22/EA00djDK5GgglklYjXk5v6o=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LWxo4R+bOdf7kIjJ6/owefeOvkBEa2K+AUFmYf/NGr0IlWDm/rBMkA5Ykf7inYDWj
	 cYv7VoPJh9FpdFi3xGDWrFnmvNfN8wbsfi0zycMOD9LXyKsxIWRdvzDJBmTXDSl9no
	 gkGei+QQOvn03Z6WAv+uHJrPpo0wU1Bkb2r2cW0a8g+R9GYCH4lqWz4sKpT/iWP3SP
	 riuPSrrpAv7ZQ5vo1ru9sMG0iZ3lsYyQTmG5kRvQX7q0WMqRHUJWj3HQtH4A+Hf+bB
	 U1kVi0B/2tVFeF4ecAdElEddY0uFZ5erANwTYygRJxaBm+X4puGq9xOofm3YxzNYyf
	 oI6OuPPJ5/TJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B32A40748;
	Sun, 13 Dec 2026 21:44:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D98125E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:44:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 63ED5605ED
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:44:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pFx7IbnZ7FQD for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:44:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FF3F605EC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=QE7xYJcd
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0FF3F605EC
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:44:18 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QE7xYJcdBQK+X/Xnfw7cV2Tw9bF4jalObGARQ/dtlWxGjIPgvABnS2cv3OoQQDxhFdQXagm8Nb+f6Z7I1h1xJeUCWEEWTqN/GbftfkvJ2r+1gNJ4pAjmJJXw6kCDgarIstJSUcCvzFGVwtOYNaS8rOMxcc9oazvFgGTLWjZAc2noz0B6Fbrh+tSY0OlRdXAUpwJ9wjBWpI9o6XRCMmSgUgpX/2VWwLwqmGWaWOEuScxiCB/uwOJf9xvFHnnFcFAeSRFRSzhD51/asyPdw5MykVCC2X1Omx9mR2kPMgWz1K1mLRZNEByZTjJUcBuWywjD5E+xfx1GEexa823iC74YDQ==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=4ZIzzPPwveszha1LOgJiDEdsMhr7WTLjV0g5MpXMaj8=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1154346072; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:44:16 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcrMd-00000000spQ-2JOu;
 Sun, 13 Dec 2026 22:44:15 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Petr Vorel <petr.vorel@gmail.com>
Cc: buildroot@buildroot.org,  Julien Olivain <ju.o@free.fr>,  Fabrice
 Fontaine <fontaine.fabrice@gmail.com>
In-Reply-To: <20261211222617.232171-1-petr.vorel@gmail.com> (Petr Vorel's
 message of "Fri, 11 Dec 2026 23:26:17 +0100")
References: <20261211222617.232171-1-petr.vorel@gmail.com>
Date: Sun, 13 Dec 2026 22:44:15 +0100
Message-ID: <87pkv4etzk.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/ltp-testsuite: bump version to
 20260930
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Petr" == Petr Vorel <petr.vorel@gmail.com> writes:

 > Signed-off-by: Petr Vorel <petr.vorel@gmail.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
