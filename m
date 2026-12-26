Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB2D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mtR0ztuk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GCln6KRm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBBD740B2D;
	Sat, 26 Dec 2026 14:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UeDyXa4dlXrk; Sat, 26 Dec 2026 14:07:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2CA0540AA6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294049;
	b=C2Dffndy+jmHxFP7lcSpbbH201ZNWAfHBsHttzo9IfOJQ/ldAFyJ/XCqzA1Kg2BROh2m
	 xOqyjqBoAh3TV61qHqsfMScdoD5ZSuv7EKrUN9e0h10VycMPeo+IRfkMb8MyZCH3NmotV
	 oib7Ij2hp7Ny5vbGAvvH+7E39PJv514eYZkKA0svu3DQMSEt8ubd5RCpX6j0RZFk28AwD
	 2Ovhg3UBGtYaOGDMRd4wWn2eXD44NmO5eTkp8Y/YmCCqizTl8Eg0a9KmTC1MH1dQKg38t
	 CJNxsbrv4OWG/qPjSo2/68gQ4VLtuhMAqfbI+RgMI94PKuBafZ9Mofq4z1SLCh9Lrog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mesjh9n/WTX+zh6Y4TVg51SMExPmgf1tTsXV8VqQdsE=;
	b=Yd9IrJaSP24BF5p+Zddjl1f1E+yBYyp2v9PefqnprzURUwz3C+MYVun98PZj+q8eOROE
	 GJ3fb2lSYT/mtNRrNIyLGuBnKDVumZWjLYxAXCVvrCSRif0pOKYTXwUeanjfaaTXVprcf
	 HxGOYY97SaPLwrqqa+ylP8d4n0paveBwYA9AhpZkwuSfvIvJEcfRs3kLao8eFKWf3+Hkr
	 +ijRf2WZBMhsjjvNwnt+5dbS9aG37PK/d8ELchOuDMLb0dHZelgQFzxVafP+7AK7q2OB3
	 vRW71qtA9LSJnLdTB9iqiZpjc5R48J8VebWb1F6D79kAN6Dy19PzuX8QwfastDdh7jg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294049;
	bh=mesjh9n/WTX+zh6Y4TVg51SMExPmgf1tTsXV8VqQdsE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mtR0ztukfeslgw4cpbGM+zj8W1R8H9rZ1hgaMcVZNOZK9I++9HZWoVBWvRnFpv0Me
	 QHCTQAxqeLp4pfvZYzP2aQQV/XYwy45QVvkelQ4Td+LrvyEKMcm+yIs7kqB+hz0Pcx
	 439m/JlHFeX/9lbHQYuDdV+299pJVwcC7tVwh3qXRuKZZ1q1FF8CAf1DhmTvwnX2jP
	 D3sZICzui+KVv8y9VXkMohIhPsuXPMgEa+r9E2ZVC2BDXFPGewUYFpVwORsLzgjT/5
	 SuxARHXDoU9q8FFENIJO/fZ09zPRTU8AEzvMBBLZSDlIQGyGdgNF8s0bjR99xwU+3R
	 aDPQtXxFd364A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CA0540AA6;
	Sat, 26 Dec 2026 14:07:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CFADC1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C0325400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rKZv7amvL73Z for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:07:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E0C3A40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GCln6KRm
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E0C3A40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQYx7X9Gct6mhSQbxIJhI; Sat, 26 Dec 2026 15:07:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294041; bh=8oVSPHveX0b0ffpuOMmvrK8P3SieSPhl6X8TM6SjGrU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=GCln6KRmU3oCXI48O7vuoV5RWE2O8BJtaafw1n6VfWtkJmfvb2CwuqPK1J4BJ5jL1
 /4pmv1wfGo6eL2m+ZAwqLBR5B3g2jHS48jPSdII3M4d823B75NI44oU33uPZsSL/7/
 myBEdSCxhYk0K4hhYklkEhpc/6nvVyVfzG6gJZ0rE1+58CxJBrQRJqFizooVvf1rs3
 3Zx2vpQ5vV47TylncX3A/mwh66UqlY1Ere0mGl3fj1yLYwIHSHcA0i52Oe0+fPezj2
 fOTsVoTCzs4QBYdGkUbxSU24YeDdMGdUiUMmt/UYatK4Ry/A4MY8GHM4W8uM3AG/aC
 KmgvvYOGY9Imw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: adam.duskett@amarulasolutions.com
Cc: buildroot@buildroot.org, angelo.compagnucci@gmail.com
In-Reply-To: <20261102103825.381431-1-adam.duskett@amarulasolutions.com>
References: <20261102103825.381431-1-adam.duskett@amarulasolutions.com>
Date: Sat, 26 Dec 2026 15:07:21 +0100
Message-ID: <179829404157.3112765.3056585534342280655@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP76fzS4QmCJnvdFCiXARqMLhUuWa6LmiCGqSAA8wchPSIC6k5FIl6dGtjq4RpPeugVS94qmato76U3K7/O+mb5VPpHOYfZjpaNkGG7U+o5vnrAJ5J0t
 eJpn63/sf6qg4yesXPPR/q8tLBHRBRVM7PSNmzRGcj4UNUblGDy1A5kY4VwZDG9JiQZTGJ5mpmAshqRELkesZVFUhrBS1Cn4szURgWlW+9YvdGtdvj68bl3h
 ciVotZZOcayCd8/CBf3WbJ8Kmdpzn70C38ontm+FBS0HBXk1WMegGV/8tGC9GLV4KEc8tsBxOOjNOnmzHnMbQ1IDW1vM0IclVPOVLZTIwTU=
Subject: Re: [Buildroot] [PATCH 1/1] package/mender-artifact: depend on
 BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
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

Hi Adam,

> +	depends on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS

On an x86-64 host with an or1k target, host Go supports cgo even though
target Go is unavailable. The new dependency hides host-mender-artifact
there. I tried this in both Config.in files.

    depends on BR2_PACKAGE_HOST_GO_HOST_CGO_LINKING_SUPPORTS

That kept the host option on or1k and x86-64 and hid it for mips64,
where host cgo was off in my configuration. I checked Kconfig only.
Could we test the host build in that or1k case?

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
