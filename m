Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313D7606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=da+VWUXG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WxI2gAIn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09DE740B43;
	Wed, 23 Dec 2026 14:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wur9Nz2dJ6yM; Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C07D40B10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035053;
	b=WsrpXx0eGY86tKmQnpl3E9rqM9N1OmlS0govL29Ty4xNr7L8EGgh+AHmhb26YV8AkqW1
	 yXdNwRVs0F7aWmaQQW9KuutaLCs9OVbNgs9K/teJ3neULtqjx8lZb72l/DqGwJsKbeKLI
	 LxhQp3TwEdLgaIFux6doxx7hVo0pcNH7Q/cJa/fu21Ect7U5dMrJEEqR90y82v8wXvD+7
	 4Sav0Swg84na5G7+UggiBb383csottxYvhpS1NbSjrBDQsni3up3qMlHFbnMkEpL8ZZQ+
	 8K4RIFFXN4s+qvn4fiFRvvcQs5qwx0xOvTVhoHs92PX2+rxBgkfGYzanOsO44LGCa+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yfMAM8vNoj5fYlaKPFBNzturle9XuanvdGGAuagIJ/4=;
	b=OWI67QQZvWKZptfGbUIZD/Il4p3Ks2vp6hiW1MFB7kHo6isUKUUaNtY77ORtmQm/kCB5
	 +e2ec5YuWRwzkAqF/DVRmLh5gmNyFxq0zjdP9F1XxYAexI62FK5UTNdRrN8GeyNCEJZv3
	 rA+uzrM6zm//fWdtW6fVg6WLmR8p3iaYB1u3sIrheXVJ4DKIlZ5HlNqjjygwxMLuTBaHi
	 Bh+BTxecobeZVq3Dmu92uKp/ohccNP2Gbq9uVZlDfimLh8WjgMM6u63QPersyTU+TZbQl
	 k+TdOORCpJN1kEi2HgPYF3UDdezbDxeTrErY00UdKqAtrYmYUsGGPdQsuBxgDdafL5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035053;
	bh=yfMAM8vNoj5fYlaKPFBNzturle9XuanvdGGAuagIJ/4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=da+VWUXGLx88GlVE1ctHm8LyNDiFynXrSL7LeCRnNgUNRal3h928Yq00WfOTv0GeE
	 JCGVeptbxgPDZczk0RkXFNZaPQBI5i1GQNuWqPWmDq5ed2A4/qxBZsAfC2sm2efrhS
	 69rZBT5Mlud1xMMv3IohaiQthtO8m/vFL+N+82Iclh8a1Rt+ebb3D7e/nOzQb816HN
	 UNlbqmYQpoYKXmmbI8FfhGjF/a72yrQk7xiYeDBCA2CvjjnaewVUS54VO5yR97DPNx
	 zo+etI30veOAqjoGgyYoZSigB89lqji98ka8ys1D84cwwq9xqXrEeHveNcuHPPjbvW
	 EUxpo6zat/UCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C07D40B10;
	Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B1BE2330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 975E7403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vdju1I38y6Xc for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 10A0240198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WxI2gAIn
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 10A0240198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:48 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3IxWkUmV5J9gN3IxGkdR; Wed, 23 Dec 2026 15:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035048; bh=PYDNRQn+JABNkzoT98WxgfLweHevd9gA5NVRAFIyKZs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WxI2gAInYNcq8AGwUZYgVp3FLi4Kci219c4YB1HdHIErWxM/87jKxjwznqB5Bg2Zs
 KAkpWr6GLbRprvgr+gwmQ+iulpvCrj+35KSnWBz7FueXzh/SiqUA09YSDcwfXgHSQJ
 GQSGtjF4cejWlsBcZIQzdVRg6OorvYPjuTcWZuH3UmfM3o+EHR7phuYgI+sTKbAixI
 GXddLl3Lmzc5OPZeXyHvTNgCyANyOMJC4QoTiOYWijCxS1a8XlSK7Ywodc6EVAWNCv
 bBjloHHAu8F5qW0DnxeffBrgKdKD20XvmuzOvL37c3Ql6xNrjmTS6l1Wuuu/CwCob3
 aSgNMMc3vv6jg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Matthew Weber <matt@thewebers.ws>
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com,
 yann.morin.1998@free.fr
Date: Wed, 23 Dec 2026 15:10:48 +0100
Message-ID: <20261223141048.3536656-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260909123925.29971-1-matt@thewebers.ws>
References: <20260909123925.29971-1-matt@thewebers.ws>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOYo+LrDWyCAwexe7tPCA/ghvz8VUzjkNkXhVNGD0RPcHf2dmFHID2Qf3s3Wd12NPUXPp40mjp5rMA28J9oLZorb5iRU7TIJ8H8+wQ3hhue+/xJlAayd
 1UUrjAUJHAVVsbTicD7Yrj1hMck4rciyBmue/bhz0giyIU7gQcZKKqwS1oO0kY4cGtIzJuaYhAmautuEHJzxblTSyiAJZKeEwVQXNTbkjt34PJPfJxWmquzo
 jBMlEdb8xhUyLJcf8KV7GzgMum6zkwTZ4teOPFDpk5QDjt44BTyIbqSgOpdc/k74lS8z4J7davazDRGtcmfinU0vU+x1hscWA1hGy717pZ4=
Subject: Re: [Buildroot] [PATCH 1/4] support/scripts/check-host-bins: check
 shared libraries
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matthew,

> +            [ "${dir}" = "\$ORIGIN" ] && [[ "${file}" == "${hostdir}/lib/"* ]] && return 0

I tested a shared object in host/lib/sub/plugin.so with RUNPATH=$ORIGIN
and a dependency available only as host/lib/libdemo.so. The checker
accepted it. For this plugin $ORIGIN expands to host/lib/sub, so that
path does not reach libdemo.so.

Could you compare the immediate parent directory of the file with
host/lib for the bare $ORIGIN case and add a nested plugin test?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
