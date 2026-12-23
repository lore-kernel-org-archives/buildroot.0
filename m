Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C013606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O9MOheRg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=apuxwzeU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A72FB40B2D;
	Wed, 23 Dec 2026 11:03:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R8-NW--RkpMU; Wed, 23 Dec 2026 11:03:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE03340540
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798023828;
	b=kzOPyGqNk7Xg0xuLWAzZz5EnpmPCTcWMb26+1ttDUfnnZL4M1Y9dVbrXmPCLqZVUBwCR
	 1SzFZd8OAyOZ++vGjsHapwMz1EoCwiO/8JnHwmVoxYeFe8ENlvjYiOydCF2+K/8su6eDH
	 CYyBKNDorfHU6MPmNPt8rgVqx4MjGcsdFm9a1ptqYrrrruV6UUmd2g8UjUI19SHwfDaJP
	 G05fZA1qeE7N2JJWqFywpZrhqPmNWSCFVD0vX+kNL/wpXl2L5FtLdo7Wg9A2I8xtO0ohw
	 6DFcxQInG3rUakWngrTs6dcmvYzlZ8iTPhCcVeJeoX9OVrKPqN4CQqQf0Si04x0X2kQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798023828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=e+P1ELvzPw289c4boNY2z3aANafqQpXKMbLc/VL74U0=;
	b=cFG25uJg35SrvR3WQEzvCbFASi1yDtz5L7hZfY9hKz6zRfdcJB1JTivTpFYmT0GZ0B1e
	 pc+Hg/IucXGbPbFLNMi5zgX6sh1p+3fTqPTuMYkoMCTwzoGbK2HxKVeZpxW1Z6RxtmfG8
	 6OZY1w1rbJnGO56jwX7p/eSwh0390WtPYH5rrysU3s5EzwsogAmdOnyPO2zdrurBbBbuc
	 yOcWXWDLlXtRLn35Ea8AWGMuNPI/pd6EUffvioGd2YG8BhHdwcCwQmE+V1O+e2XAxk1WK
	 AZauWhT8Kt1t16KMOhz+CDmsoDoVp4BvbzEszVzRaaDIZK35eBfLGUHLTix1Gs7S+fQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798023828;
	bh=e+P1ELvzPw289c4boNY2z3aANafqQpXKMbLc/VL74U0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O9MOheRgMp/CT26i3fbKuD1eh8E3cEYgRQ+Ligw3yqUvUO5gZvfNqa/dGBRIq3vZ0
	 CMUVEUaWocCqvp+jXMg/GtakFG80UjV5Sqsftlqr914scqZNj59zlImYCoakhAUVBs
	 CMzZQxXXKEVl0zv1cATWH+tI06ElKfEmyB31mPYOdupz54+ON6tI7zYjgn2DlFmOSM
	 qRJfmSXAM5BK9SZWNPM4+0mHk/AWi6dByQZwtHLv87bySh3W/xcxU8/AoXdV6yGub8
	 fqo9Ma8OCgf7Q+8FL45VNtJvgOivx1lRATEpQaKlDQ3zCc6QzMptEHQja2UM8cA88N
	 fvjGxQ8sSf47g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE03340540;
	Wed, 23 Dec 2026 11:03:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E7C442F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:03:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C2CD5606A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n8HSSjgDYoNH for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:03:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CE67605DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.132;
 helo=smtpcmd12132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=apuxwzeU
Received: from smtpcmd12132.aruba.it (smtpcmd12132.aruba.it [62.149.156.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CE67605DA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:03:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gK8ExTO2aV5J9gK8ExEUwz; Wed, 23 Dec 2026 12:03:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798023822; bh=kD3PR86ZfCvfn/jC8/tyLt+PyROBwO0BEAQRc/bhN0Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=apuxwzeUEGwYwqzZwb2RALGstAN7WuHQbtDDkwt47BfXUU8yEyu05uJcZ3VwLbq8g
 VbE8qScnDdvqxxMyEre3lUyb4Hk8BrOrmU4HT7KgIShWAx3dZuKqsw42yuNuOQS9jc
 Wnne1B52DlbkQQfITBpy9e93+FjuYUiGjsrWl36GuDRq403FA+FZwZCl6rHsIAx/e7
 OZX2BMGXpoXZxmiHrsY2O2brtzJ+BHFzynOP4Wq8C0HTSS+yRQov5xe7eO7yFPKvnK
 eI6fYcrs9pM2rWjR1H9MpGrYvjrLmYf9CCLfxmnasd9ytgkeWkMrOF49gU/xOA3FEo
 3UuopsIbIrmjw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:03:40 +0100
Message-ID: <20261223110341.1631976-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223100035.2310429-1-chakrabortyshubham66@gmail.com>
References: <20261223100035.2310429-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJnN3ocUR/pRee17NSBj3Sqhm3umc6moEtzO6ZPO5gzFG/6V3CG1wiRDmZTadUtkfk1tOGhbNnH7PA/Kf/DyOrNnI5ZYHZyDaiAk2yYjqEi8KvFEj/jp
 GUbtQMsvei+kaVUH63/ATz3pA9YW6iNBB7iNyXTSFMOOBi6tiLKiijbPkJW910YNdOjYq1zmS6N6+payW+2DQR48ZBF9cwZljiH4m/ZrdNLCn/GR0LkO097B
 cdCfBF2evYIQ8ub58sSexIOqJRdFh+E/QEYE63gvDSs=
Subject: Re: [Buildroot] [PATCH v2] package/libzlib: fix build failure with
 musl on s390x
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> ++#if !defined(HWCAP_S390_VX) && defined(HWCAP_S390_VXRS)
> ++#  define HWCAP_S390_VX HWCAP_S390_VXRS
> ++#endif

Thanks for resending this on its own. Using the VXRS definition provided
by musl also avoids duplicating the bit value.

I built libzlib 1.4 for s390x glibc. I also compiled crc32_vx.c with a
header wrapper hiding HWCAP_S390_VX and providing HWCAP_S390_VXRS as
defined by musl 1.2.6. The original failed on the missing macro and v2
compiled. I did not run a full musl build.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
