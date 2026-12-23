Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C915606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iTg6Twng;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n2ZCAS8s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7602C404EC;
	Wed, 23 Dec 2026 22:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wr3scfg30QhI; Wed, 23 Dec 2026 22:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ACC5F40572
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066705;
	b=oAPhdpCoukL1C9IkRRTB22kj1tCVd11W5jzYuqi51ylxzxv8oXkKMfRniBYSiTDEFCIo
	 nbbmSocvyiXqLfdub4hGc1+abQ4bVJvwnrez0WCBlrmA4zGG+fn7MW/ovSEJgAPzUvbpx
	 l6aUgJWRpwsU4KzYCDq2U8f5GjD5jMVcBNrhwH/R3BnBYncXd8v0U4Pv/cZEWAAabvdl+
	 eZuMfSDHIhonr5fENTtt9w40kq6Z85OLJSjLkNPKALaZplsIAdX8KcHzBYA2MrWnqpk/P
	 Dj30pgwRQtKGRbRXLSDf94HjQRaF0UlNKf2NpFBIRWrn280LcC5I++K4vyBgq5SaSRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VDAB0e1fS9E1Am/bFFZEb/eC2d8/C8YTo62zElInefU=;
	b=plaAgKB+3JAilDf5RIlSzLnLJHAvjiPUwKRoJ/TA0Z3KzzwdaT1mIiP1A5y04sQQmAKS
	 lWlp3TxK0to85v/8RmKF0yF6n393ZZi/eHkFlQdpe5LNcRZvZkye648uqtdyFoPr75rIy
	 /vBys78jqByUrdVDXlNRlBiFcZJ13sGSosntC80nL+QCbd6jcoy/lGB7xOt9KMUdfoCby
	 1ftf59twQQza2OvMMdclNbBt+s+y9cuRWSfbCW/MJ3sfqjwTLVDxcRE6FiAIKGZ87Zmsw
	 n8rFiQ/C5qkWRzeSIIsW98Y+RJjAUD8QTxo1drJD0DFk+2R4lchyQPSU5vVfeKnHFkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n2ZCAS8s;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066705;
	bh=VDAB0e1fS9E1Am/bFFZEb/eC2d8/C8YTo62zElInefU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iTg6Twng7cIUUw8N2WGjLgM1+imj3uYJhokL8yeDqb0VSO5aEMys7or00wQkrk2Wr
	 Drha+FkScPxOcIAAr2jLoOIYFPekO34hyQHCg+jiucTonE+1eYNYWlp3B0Ng1SPtPQ
	 Ovu+0jV4kP8ztvbuPL3ngczlAUhl4MRlW9fD2sEIaFnpGAfZMx1TTBWZ6uxW0knGWL
	 3Ey+Z4siJACpCNHrl2u8BdyQBF7BhELCjJkrLhaRg+HyhLBKpiY54wbfPbidQmAg43
	 19Q8a7W+vJvfIHEhz4O2OIIr7TLRpbZcubKfJ1wRCWqjUMWk3lLjHXDcJpEZfWHRXY
	 w/4um7m3jlzfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACC5F40572;
	Wed, 23 Dec 2026 22:58:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D94246C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BF0A540B7D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uvlholCSKjnc for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B94D440AEB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=n2ZCAS8s
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B94D440AEB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHpxShn6FSE1gVHqxPweT; Wed, 23 Dec 2026 23:58:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066702; bh=sL370PAiGRvDTUeqPjtHn6PEz3CIF1M7FipzlQYeBrs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=n2ZCAS8sOn9Gs7de1Rpuoq12pPDZ7pwPZHQ+WufVWCky0xjRaij5MvD9maIdaxkkL
 54XVhEPZYSQRP7yj6b8ul308TgpaC/EPomgKLiveyalCfdwDdJuuhiOyzLJQN37bh7
 CvceleszipDGhjeLNOL8MufbYliF1d5/pMoTuHMCJWF9OE8+RCWMXTll85sFgB3KKn
 DqF62imp/ryq7Ls8mvcB9UBl5r7FTnVMlzNTpYkrkaHPKZkWchBcK8KWc9HhHeDvqJ
 UORGCju26mx5rOE7P60uTzZzVg643E+FJhX5HqFVIOutVAXCilg3iCbMnZH5QhN0iw
 BXhZry5ER31iw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Charlie Jenkins <charlie@rivosinc.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250410-improve_merge_config-v1-2-13805f34defd@rivosinc.com>
References: <20250410-improve_merge_config-v1-0-13805f34defd@rivosinc.com>
 <20250410-improve_merge_config-v1-2-13805f34defd@rivosinc.com>
Message-ID: <179806670240.962175.11103469196416411111@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHfir0aUCvcY9kuv8C+kS1R0OHyEpTfcvVYzKCcfKL+AnZsZ7jF0bnGSLb++iSbfcnO+7dvrzankT7Q03pIM9QEdIPuEfznpo/r1GAB70ZuI5qqBy0fX
 8vxjPXqV7yf7vcBjj842MiR+lB5ZsCqr5kn9ImwTzW1dtHJWAShhRkpPYoRCmXiXeYBoHJZU3XPw5r1JRgGJGdZC9rtEuzkx/QYfkSNyo3FGFJWDbCnKayp6
 0sCBMCb3abS9umJ3UUlFrxOWpUqanF8oV4vZUm10hBY=
Subject: Re: [Buildroot] [PATCH 2/3] support/kconfig: Allow appending to
 config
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

Hi Charlie,

> +	for CFG in $CFG_APPEND_LIST ; do
> +		OLDIFS=$IFS
> +		IFS=','
> +		set -- $CFG # Config name ends up in $1 and value in $2

With CONFIG_=BR2_ I tried appending BR2_ROOTFS_OVERLAY+="dir/a dir/b" to
a base value of "base". The shell splits the value on whitespace and the
slash breaks the sed substitution. I got the original value followed by
a spurious dir/b="" line.

Please process one assignment per line, avoid using the raw value as a
sed replacement and cover spaces, slashes and commas in the tests.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
