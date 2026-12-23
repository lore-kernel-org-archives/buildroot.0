Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2BB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o3/q/Wm3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eNhfwB6B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E13A1605DA;
	Wed, 23 Dec 2026 11:03:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yT8NxX1rLcSZ; Wed, 23 Dec 2026 11:03:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 09A26606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798023831;
	b=iKzexvnK7Dld0Rz2WMWzcKKL4eEtOCPAPHIhI+I2PSboQQJ9AIIYrpsHx9GA+xkVU6t2
	 8LAv6Yp+mz7rSy5Zk6aBar97dXAU5RLTIHrTCPsG8Vp0Uxrv9+Jfh7Iwgc7HBFwelAvQB
	 vfdsZt37nZ0dcaMqcFIn82TdgeDQ2K+KZ6+DjlbyaIjWyT6FKLTEuVBcNEpu7aO/fFF57
	 6kUETf6+rBvC2B/3nMfMDiNSwYYyw6N1RthiqKrikOJP9sjJJ72jAWsp36MQPBRvdYJYR
	 74JK5ZDcmxP1XZKFCFQwUaAkQjOf+UYu92/qfIe0d4s9naD/B14/Yx6PL/nUqessY5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798023831;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ky2j4T5pHVAZoc5I1noo609Hfl9irBLmBOVJoZYISaI=;
	b=jtUjz6/FlHeDa4+5Je/1zZ6SB8cCNoIbqafXqCEy+ggg9wTG9wEpi1nevFAQxU4L3SXW
	 HEtP/v/AQu0LfcSPfnHZrwXkZKIpJQd0KWOzyAVdDw7CUhz1Z0LXUB9AbRweG2xLC4XgI
	 IDTVPRefoEOqe1f8484yD/RiPrhujhaGAJsoWLPA3KouqGG6kJmJFfRoYfe1Z7yUNocFD
	 HHNBjBQVsZTqMW2GIUKdaqmbQbdbjqqjCGT0rhJc+njhXrAfKvcsVbYKjSwjGHh8jGRgC
	 ffIPedwVkpwE10IhUbfcWPzY55Odc3gGPxhIZLQfVRzajknOIU66Wl3C3Cqu1e3zzPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798023831;
	bh=Ky2j4T5pHVAZoc5I1noo609Hfl9irBLmBOVJoZYISaI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o3/q/Wm3SyldKEzHp6c6oqxBvCkiwSjx+4xFZfrQMynY40YSkWeglaiXqBBLSiuqI
	 w8my4XuAUwe8v/BakZy87/OQpSpYLX71vy3Iq2vMWYOJ8qR3gXrsCths4wEtlC3qOi
	 iMnkNkUFNdvZ+ItK1mYhmRxVM35UJndvBfvEff5nE4ofS9MzihA9idYgNjlF+FTjVv
	 CCXhEljc1nTmqB9Cif4q1vvyrBXj+ylkCQ++YbChC12MevQIrx0NLX8IIUgxRS93sB
	 bRmAyc88lecxeoYeOtgtiRX6jJ44ub8sbKxYg7LabqyL6VdALk5fhDcmcdezNJTbmE
	 JaJUG19tQvgMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09A26606A8;
	Wed, 23 Dec 2026 11:03:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F8D375
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:03:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 611DE402F2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:03:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQbrqnq4-Hck for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:03:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CC6D401B9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.132;
 helo=smtpcmd12132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=eNhfwB6B
Received: from smtpcmd12132.aruba.it (smtpcmd12132.aruba.it [62.149.156.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CC6D401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:03:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gK8ExTO2aV5J9gK8ExEUxC; Wed, 23 Dec 2026 12:03:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798023822; bh=YAPyvQwYMm8jSaty3u7suhq36D5c+dB61HFoWpU5O14=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eNhfwB6BCCSWku9EzhVizW/5+MIbWFtPt5C1rZb9mv5MvMK7hAbIulbiE18R+XbcK
 +0d9l6bwPC7WsOBbV1RofI2c7rPkBCNiRboLSuR1OtYyxDItwvFKbAo5B7qf+KROs+
 iNeY8wSYKJvnNsahlWG073D0G8j2XczI7gBZF7ADomeCna0etDbxAcWGn6P8ihj/q6
 RM744RcjUWH6TnzgBZh3fEFOBjEZ99TJqOsUnKUbMJ1YHPCv55+aPi7dgmYHze+fhs
 WYVP4cPwMN/tJbT3A+/0NiEZnAnjnWQEidlRrvRyiUMRxOmpWBkWWnpsLGfQyXcxV6
 GrFFVC4oBagrQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:03:41 +0100
Message-ID: <20261223110341.1631976-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223102632.2511391-1-chakrabortyshubham66@gmail.com>
References: <20261223102632.2511391-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJnN3ocUR/pRee17NSBj3Sqhm3umc6moEtzO6ZPO5gzFG/6V3CG1wiRDmZTadUtkfk1tOGhbNnH7PA/Kf/DyOrNnI5ZYHZyDaiAk2yYjqEi8KvFEj/jp
 GUbtQMsvei+kaVUH63/ATz3pA9YW6iNBB7iNyXTSFMOOBi6tiLKiijbPkJW910YNdOjYq1zmS6N6+payW+2DQR48ZBF9cwZljiH4m/ZrdNLCn/GR0LkO097B
 cdCfBF2evYIQ8ub58sSexIOqJRdFh+E/QEYE63gvDSs=
Subject: Re: [Buildroot] [PATCH v2] package/ace: bump to version 8.0.5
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +ACE_SITE = https://github.com/DOCGroup/ACE_TAO/releases/download/ACE%2BTAO-$(subst .,_,$(ACE_VERSION))

Thanks for deriving the release tag from ACE_VERSION. I downloaded
ACE-8.0.5.tar.bz2 from the new URL and verified both the archive and
COPYING hashes.

> +ACE_CPPFLAGS = $(TARGET_CPPFLAGS) -std=c++17

I rebuilt ACE on x86-64 glibc and verified that libACE.so.8.0.5 was
installed in the target. Thanks for documenting the upstream GCC
requirement. I did not test GCC 7 itself.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
