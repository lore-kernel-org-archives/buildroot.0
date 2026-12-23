Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBF5606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HAEi2AP5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fr+Lqr7e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DBBE40C68;
	Wed, 23 Dec 2026 22:59:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZAnsFa3mZdJ; Wed, 23 Dec 2026 22:59:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9C89A40C82
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066791;
	b=Iir2MLYQ0ou5I1s7JymZUBTRt0Vn0EPo+WAQUhjAnw+cFK7chmosdH5q/8Hhe6AqlCQS
	 0Lt7UcHv3bBmn8oRogV648MOmuAhy1+Xjnf0zJusqPbeHJJ8lLr7xmqxDh46u/EHIjVXt
	 fcEfI2PpE4+b6UY5K/xARRzDH9p6IrsqJHxXu021HMU464UNeUgglgVH4s66FpJ4Po2IO
	 HxClXyixpUiCI1FoOjmpyaM2zZUwVRU418c2XN4gooWc+Wzq7mUGyrUefIbwhnZ01LjV7
	 elT9RH2AAhoNYNV8Pr/njyQ+h/Udsc+JRNGX/lmNia/4HcZECp7xagIAlIxseXUQ67w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=BSjLTqfEqM9Jy55hzpR74klblfwIDrYjl1P4Ia2txSE=;
	b=lhkwlRevEbC4CLC45E5vU1TzYBi3nOlTlF7nNkiIcKkHTYdy4jZey8W6Y4UgmdCqSf+2
	 8oFuc9N9c9dSBuEEEZLHWbymS5uaBAjR1kFq2OMPFDuS5B6eTjmwIahCRxC5AKjh4dfGz
	 hfZRHWqMSJU9Txj5tbA4FhmG0kvn9M156zkm22v9Nq1Xd0qQ51IgyXbGsp+Veuepz2cs0
	 zXUgOaAICn3YiLaPE7/1wGv/IUuV0VZU3CQ3LBTrNF5CcziKpaMc/7eZVLtU8Qi3+i6E+
	 0wMrmXHarQD6Wmqla16EcMgqEksgDBu+RmqFfYFII8JWAepnBQCbih3+IbdUN2Zn8Lw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fr+Lqr7e;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066791;
	bh=BSjLTqfEqM9Jy55hzpR74klblfwIDrYjl1P4Ia2txSE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HAEi2AP5lZg3sR6azB8tKpGcU1pYpmSY6xDzJKvH8Nq2tkgwHjMXh+lSdU2cBmNIT
	 05iUE4dv6hL2/zuI7fFExU40uiX9MYg+yQtifgNSuWUnuY/eUf4In4ojGEujg/3GXM
	 84QvGUeJsJdG1UZgGBuVYNHnrVO/7hhoJWhddmX8UAy+oc/lsyAOUBxRdIHt3FckJC
	 YauO9ihuUuxOTVv2+3tz4Z9cYV3eBxZBHG2boedIRZRX9jjN1MszwXvlBipv6mhLTr
	 DjIHKm8/J7X2XJNTGqJ8ysT4SwE51z+lPagj1Cf9azvlYn2BfTADhv5TRoSIbcI1EG
	 BSA70BGpR/Zjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C89A40C82;
	Wed, 23 Dec 2026 22:59:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D10266C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C25F340C84
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D0nCx-dyZpEc for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DD8CD40C68
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fr+Lqr7e
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD8CD40C68
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:48 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJExSiDFFSE1gVJExPwt0; Wed, 23 Dec 2026 23:59:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066788; bh=k0vl8NNnppRsS+gy6VbfAhoa0AxN7qhnfCG2jCAX6Ww=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fr+Lqr7eg74YqretVo4DC84KQMp1jiysx7xslPTnqoQSd1F7oPHS2F/TaOjAuh7rB
 quw+59/aYKEwqjMm8FTxtVPYIx/htww26mTuv6eq4MljoPMOfUWme/Pkhcgtreu354
 KRVauB0JLS8xh71jAM6D6PjV5C+dgWYR1sHZOT/b/nFXWcBMRF+KOL44XD3+KJOTs7
 gM13npHCsXEGiHPJACVViZJuCkV/DKHX9d10tOBJ6cydjrHJLlI8DqmgwbjwHfnTuf
 856X6mPloWgspN6tVxF0xKIJapUtZV0HNVt4jCl/yeSWxIVioe9HMzxkInS5vIh/3W
 zkhMttGBcp5HQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20250612094157.680899-1-ps.report@gmx.net>
References: <20250612094157.680899-1-ps.report@gmx.net>
Message-ID: <179806678849.962175.7575463057555074006@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCcmL9Q+tXuLU0T/zik07jnMO5TJJJ9xHV+o9qBBK2cX28yobVbLXlFxS68FYgzNHscDTEWQHxMtqhniixGFIWhlJ7DD9NVlCf0d3e/O2K+wmPEyHIvE
 lffqHPb3kUPH9EEzNo2GyRiFV8uZJXowta4ZLsoqm/gAb5KQDyQWz0YCCpBK5r63vRUfKxGLdLc7FYnAFT3vdnhO1Z+ko3guoKDqyb7I5HhPwmIECwhl+G35
 O5406eiajRi8VIaii3BpvbLIn9s3jGiuYjlhz5PhGAc=
Subject: Re: [Buildroot] [PATCH v1 1/2] package/mongoose: enable IPv6
 support by default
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

Hi Peter,

> +MONGOOSE_CFLAGS = $(TARGET_CFLAGS) -std=gnu99 -DMG_ENABLE_IPV6=1

The ARMv7 library built with this flag, but preprocessing a consumer
that includes the staged mongoose.h still gives MG_ENABLE_IPV6=0. I
checked the 7.24 header and it has IPv6-dependent members in the TCP/IP
interface structure. Could you keep the installed header configuration
consistent with the library so consumers get the same definitions
without needing their own -D flag?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
