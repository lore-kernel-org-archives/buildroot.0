Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4CE606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 02:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ggNEMmWP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsZlUqDZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25575605EC;
	Mon, 28 Dec 2026 02:22:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TxBMLwGti9zc; Mon, 28 Dec 2026 02:22:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3EB06605F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798424526;
	b=E/pjUislOuMszir4tif+98lsySJz+EvnOUwfFeEg/dc9Cv5iTpX595LN4ueRThd386yT
	 UwMLWq9NYf/hP3Qsv/k+DWaY4uFnvDinzFqj83oWTTYoYoVPkUiYjX8PD9Dy0yZePIi+v
	 fbKCYAdHg2M9gRx6Kx1Xl/FUCSSV1jS2oc1xTnZQgOXTjzPKTXb6s2Ci+axGLl9abKurT
	 VMiYe8J3FNzfvg+gpwEFdYqOf0fIHCJf9GZ3urVaRr3fEHAoXmzKnlh4uBXb5tKRmN93M
	 Y9veVo3B9pDIK0L7b9Ru9Kp90ghCnG7UeGeIAqdIXpDSYMcyNScBgx1qVRAyE+z5C6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798424526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zl6gEs3W9ZlmbgOU2Pom/olIV3B67pI/FE9RchaYApk=;
	b=JiNrgwvr8YWXVugF2WU7yxz7ysEerpnlhzy2rSDMwt7/S4nCFZYG1YPywFi5xRHOS4jT
	 W3DBB5+FINUowRtdB4Jf1zj+FMoLY8CJtEXYDTqIaowuaiWe4+7WjCHeRNcKV3mx+sBG+
	 sJzQLJcgGAG2u8w88hr/jaeWsPBUdwskJyuza8TNClJmX3PXQ3jilopD+KSi+hBp1uZi3
	 zs71NEW14SjRs0gDIcETGVzKVaAh50ZcgM3hcdlixVSrRHtoT9+RA+/i4CGFhb/KKZmKG
	 FvXE4PbgU+jbf3rXWE/jdaJm7SFysK1wfuJH6bBYsTIprJK897TAlJtPOYLHJrfUkuw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798424526;
	bh=zl6gEs3W9ZlmbgOU2Pom/olIV3B67pI/FE9RchaYApk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ggNEMmWPzUVdLNZutZvGSUhJkg58RtbCkmpywKISLPFXl07vP2oWwwX3UhNQmtcAO
	 Rj8l9PncRMJ6VQGHOHb55RM+fM6Z1dhXFWIG/4Q+bn+jH7OFhHgeibxpd8jxLLqMza
	 +ngzgqz4a7wmeDPOD1egY8GPIhy70Tq3T0wRYW9/y9HVzLzKGq4EJYrlehFsuYtOMV
	 9iB0+Jh7+CbL3zcic7BoBNLf1/Jl3aroA9z9477DBTLPI4X620XlwDF8YE5LBNaFyR
	 FLeoZ758SperafNY+y9iQagG+JPIdrmle/DlgokBH5nEE8of0pdgoloUF6ei5EZNSC
	 XDnByWJsDQNig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EB06605F1;
	Mon, 28 Dec 2026 02:22:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A1F87AA
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:22:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1C0A140563
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:22:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HJZzD50ox9Iv for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 02:22:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2DC0840550
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=BsZlUqDZ
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com
 [IPv6:2607:f8b0:4864:20::62a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2DC0840550
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:22:03 +0000 (UTC)
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f712c0186cso28485345ad.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798424523; x=1799029323; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JnK6yPHVEpOH7YS3VyHTzsSMjg1gBFawm2Y4XuBzpEk=;
 b=BsZlUqDZ+DJjcZ4itkQhkWdc/G4mGrn7TUr9aMIwoyg8n/6pt2jEqpNS+Pr1l+kUJm
 WxYAGy7rGwn5clwr6OcJt/AuqwUfPIn2SE3C0SoPWYouULEnbrLXVLwoQM0gcvaUZNk9
 689lHS1ZonoYNGkasshbZmVvSQtFRfnlPdo2fBZGe0GdhvzHOXYE3Irj/ZFSE57+niB1
 j/EBmVFZp5M6oKxWjRW+MkNPxvwXAu1m64TkwrQdsLsQKV7opIU9VS9bz1NazN5IRQrr
 QrLk98KzELofCTlS5FYIBxZsIPeOiny0ukjRL8pva0BwwXnf1j3uYQjp8ef9UmjzJHRz
 hEdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798424523; x=1799029323;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JnK6yPHVEpOH7YS3VyHTzsSMjg1gBFawm2Y4XuBzpEk=;
 b=TAvySF/r67bAy8MBMZxgMT+oeeKJSqnEDdAy32niO2nDLDOBPi68Qqs0354+jHXB6b
 bMVrs4VGwpr5KkiawUqKngBoPZht2NdNcxmLSJzOdmyDsm5cstb1jqCBGoOaW+4zAvGG
 czWcmTVIY/WCnLacbopJvmPp8Sm9gfLJtZW6yhUYDkoR43ZMC3RQse8Oto7tzE/Uj0c/
 y9vrOlpEsRpDJNhUHOH4EXLIFVNZEYiwUVpBXR8bucBk4aXDG9Zt1u7DNaakTI6/1xUY
 uHTmqcufl/N0h6Q1N1npEArE2DlNgnOEX07NF0KLLltoKltQpYk/RJBm8wpRHsU3gztq
 ZouA==
X-Gm-Message-State: AB4q+uFXmIpzdat+QJ5Fl7y8aBfS7DLwaVuhoR3AwXWKHJAyvCaj8ss/
 ZTpP0HxyMCJVAOZedNIZJ6fsoDoCwdsZkrwqibEO4+eUo/AUQOiVvxDJBe1PKEhmVSRm7w==
X-Gm-Gg: AZFdTZfmUm4B5SCmlHE2BykaqgfBwGE4qmLjn4Lxa8QeNdOdhvZxfzBNOgHEiT/FRsq
 RvFOxC8qplqF3KNcT8pomxmqb++SqD0Y/Y0KiYJ9NJvvDIrfij/uQxH3rbdcef02jGNiwO+hElc
 QJhvU2uQH9csR9SSSCTGZfUtMz4xrk8vPTvWr8epl+X28lGvY+zUNfBwvd/qQ9To0wyeQrYVgf2
 3yrmKyGHPvPH3rhovJoxHzmyOSf/+cQT+lkMQQ+IXvvHknDgb1py2zzpp0mXzZbk+hRZoCr3khV
 JMtLykxPlc0AwXuUPt6wXKz4l6BgAjZDZ4zSzjD9cTLy176XUvpZ9X0juO4PV/GjWLHKrVGx1ce
 3werKJQ2K74aIIHx3TL4t+kFR5L4WMMqbRKWdRcVyy4JC86MyPpwOmX4XR0wpDsVafVAn5nPK0R
 B8yXDv5WpSlrmJnoQn3UNeIIgUKrNhfGbQefpZbo9m/R1rDUI813fFgB/j1foofei1XI9PbGm4v
 tdVBWDHffBB+/Rsno+usdFBATMPinfjD/iJuZD+IGWDOZKrZAwwRMoSRu9Yb4VD/eegDrzci9dG
 K6KDx+t4Z85TfhdfcCRLmQkXgs1zpkQrb33Q5oop69eie86eDKDc55uci60k7FjcHMQiQOXrxX6
 wZcSAb0GmVoQ0sUSrQWtEF1SepSINMypZVptCkPfT+6fbQQfwmy15y3LbvuGoc8T7MBidk5PWpo
 m4tekNzYyKMS+JK6D78P0QPaiyC2Y=
X-Received: by 2002:a17:902:ce07:b0:2f7:4663:be52 with SMTP id
 d9443c01a7336-2f7722c987cmr148206445ad.26.1798424522987; 
 Sun, 27 Dec 2026 18:22:02 -0800 (PST)
Received: from arch.localdomain
 (ec2-54-178-59-93.ap-northeast-1.compute.amazonaws.com. [54.178.59.93])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a50fcf3sm171406745ad.52.2026.12.27.18.22.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:22:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 10:21:50 +0800
Message-ID: <20261228022150.1314785-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227140058.1143358-1-yegorslists@googlemail.com>
References: <20261227140058.1143358-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/fastfetch: fix build with GCC 15
 and -Og
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: jerrysteve1101@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a patch, submitted to yyjson, for the bundled yyjson copy: GCC
> 15 at -Og reports outputs of ptr_next_token() as maybe uninitialized,
> which fastfetch's -Werror=uninitialized turns into an error.
>
> Fixes:
> https://autobuild.buildroot.org/results/e49db836b162e08f7f25d193f21286137262c1a2
>
> Fixes: 2c25aaddc4301462a0920efd55f3f83bad202d19 ("package/fastfetch: new package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Tested with GCC 15 at -Og (reproduced the failure without the patch,
builds fine with it); check-package clean.

Reviewed-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Jun Yan <jerrysteve1101@gmail.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
