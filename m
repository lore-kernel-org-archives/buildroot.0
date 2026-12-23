Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FFE606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AfYWsXT/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CXhlaeXp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7053140B6F;
	Wed, 23 Dec 2026 21:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OLv2BXL1VkrV; Wed, 23 Dec 2026 21:26:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 955CF40B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061211;
	b=pqfe/M4mzyajIVa8L2tclXzAfMZ82LozSd5wsJLQVx0ccpYXGG8UhNlxBkkSUlEcLvba
	 HG+Zk8kLyvHuRvNQGHTSRSBZzPZ2eiVbklO5OZ6BF3cMPOt2fINGoYRnZbpVwfNjtzZKX
	 qJ0cfHHywhEGtV9peLh8ipK7uMb1747rP4vwYZz0N09/3NvjrDuNi+KbWsJ+/qEtW0PmB
	 qT+rpEoESU0RUXAWTlVWr5dxQBmwB3bX1cn9KxGOhih/N7mzefbJq6PDvYvqpIhaHVVdb
	 +EJ19Gq7o3VT4pXvcZBzfYgCfVqabwHevq4uJJD3UHfsPjCimM2sRSefN3R9nerYsfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wVFrQCRVvGnRw4rFcGeenmmKUIy+j/qtooeN/PclFow=;
	b=qC23DoyZvWsbpcUWOXUe66MwDh7G2wOzYYz5yzb5NeO+y1nfgkJtAbj5vs52osTYhG/E
	 fgCOQmU/JWlcUb5J3ZNyW/CebAopLiycGRf41Su8/6SIp4jQq9wCW/5mDrAvBBANWcqF0
	 yB6H+n5XLgxcHnub0CN5iS3FHHtPU5FBBaHMAtoJMcyEzVLffrcdQw+8c+QeRK64qW2eU
	 A9ro74V0/X2VOV+nxzRBKLtfOsAWdAiB0Z1k/mygQPMqHVUy2+Wbv731P1UalcuyFI7gw
	 WdI2Zs3goU2chcU/fTGu0f7KzV+OYju2Mbh/uMw6f+iQbfV96mUW6y1Yex3GBIhYLiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061211;
	bh=wVFrQCRVvGnRw4rFcGeenmmKUIy+j/qtooeN/PclFow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AfYWsXT/aC9u2c9XroWY5LnuMxoHXqZ77QhYSlsJwJVQdmuQwM0EdCM7ZLVWlc9UK
	 +U2vCEa0vBjnTlCq+v03aS2dd25JeUVqlD5jfVpdHyqkVWmvjXzAjlJ2OIug2u1pku
	 i/37KFEXyhh191gtDxgYt74wG6idlfBsWxhnh5NPz8ohhfh9QbRmn7hIcxmwyhy+DY
	 5Wm66ofwxiOIyuV0HU/xfc6/uAsPpAeP3RlfRqnuuBWOw2lojM+HcLBeFXkmPf7/g7
	 jfUxCnvJU/M2EJsYRUF01v+4t6SMfW3fS+e/2L7HyEKlcivQWCLPERxDlDfGsbOmwj
	 4luMZtOfQtTsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 955CF40B8F;
	Wed, 23 Dec 2026 21:26:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE09C2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C325D60708
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ND4Gfou0xo1t for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E1C7E60692
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CXhlaeXp
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E1C7E60692
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTrAxSAksFSE1gTrBxPhtB; Wed, 23 Dec 2026 22:26:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061205; bh=EKpuPdAc8Ms7bcmDLXGpg93tf5yLdZnAXQtMOGl4Ba0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CXhlaeXp/TjVNyURf7h3TyTHJBeUAhNumZW209HY67a9FcC6ulTihTUIWq5SBH/fN
 ObMfRapWAv+zJmvhRrQWiz5471LYh2yksVt6BzexyZHKqF36AT+xtW5r3j0U1qnh/2
 +GO2piA/Nv1L2ZYrqnx5RXK1OpGgEYuL3O+KGwsaXhpxuuDO+QWb3hi664C0Fpa89X
 akEc7SMiklF+cxxbSXMG/ILT7rxKgdXEOjeKigvz+QFOb/CfzA4LmiV6xNn38mdpd4
 f6TUYJysG9Fos0IWOYqZqq74jpt5EXK/IYu6Ks8QVXFPNXGU3CQ2JDnpdz8CYu4Iib
 zAaNqBDn3L2+w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexis =?utf-8?q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261023-netsnmp-enable-blumenthal-aes-v1-2-bb34083800a5@bootlin.com>
References: <20261023-netsnmp-enable-blumenthal-aes-v1-0-bb34083800a5@bootlin.com>
 <20261023-netsnmp-enable-blumenthal-aes-v1-2-bb34083800a5@bootlin.com>
Message-ID: <179806120557.1039469.13903017056030237906@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDod8wHAyy6Z3Bz4NqxBVHohBdflatH6PkuSozRLBO8bgZ/EswwpGYzAzEM5zgSVQecvgfL3Q/3TpiH39CgAJ7RRrMUJZFDb2SG55NlR3K58+A/vm97v
 atHBFKTErSGuHWSqgDZTKwTsOV9TA2DKv9tuiKx3DnK7QUMjmhmoeJ3Ri5JLbUkG1fZDTfU3V4JNz6LNpZkJklmLnR7O+YJttlnzK4i+XXORKslrlZrYXwla
 bEen/IojxK+liYQwxQeqMTUZAJFdr+B4bdk4MOET7no=
Subject: Re: [Buildroot] [PATCH 2/2] support/testing: extend test_netsnmp.py
 to test AES256 support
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

Hi Alexis,

> +        out, _ = self.emulator.run("snmpwalk -v3 -u test -l authPriv -a SHA -A testpass -x AES256 localhost")
> +        self.assertTrue("Invalid privacy protocol" not in "\n".join(out))

I ran TestNetSNMPAES256 in QEMU. The test passed, but snmpwalk returned
1 and printed only "snmpwalk:". The assertion would also pass if the
command were missing or failed before parsing the privacy option.

Could you assert a positive indication that AES256 was recognized, or
use a working local test configuration and check for a successful query
and an expected result?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
