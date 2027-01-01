Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602EE606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ShjT2ZRJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rClNR7Zu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 330068083D;
	Fri,  1 Jan 2027 16:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y9TsMarIoRbn; Fri,  1 Jan 2027 16:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 46E9E808C1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798820299;
	b=AZDl8aHmqBQcsLW5IetDAGRg5L08o3C+Px42WdLjvxhzuBZPokU2pAKnvAKU4LsmV3uQ
	 B0xfFkd/jepdB8Sa5O8U7ow0jjdnuYLhY3eLTZdplaV/B770+TlJ+RXVuhOpb/m6O2yeM
	 T9Z62g/4BNJgTa/AXyAcvJObSL/aP6bIozYzGWfizNw8sGcLHAFsU0Cm8tR5iZmsVM6iM
	 tqSOJ/+1EDuMBDyJmFmj+70TXTpCBBP9pyAJAMrjoFCOJd5y0zmPkpqNaYHodxoxwXfSt
	 abYiKuAOcIw+idhP24IYzvD7c3BkgkaBcXhoaioywMErKI0wTtwI8jeveyra95SrjCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798820299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=WRkNnfx3H2mDLx+HL4cL6zWbTQGL6Huqtxe00GyxsDk=;
	b=sq25SBJNP9jkCsegz9eZvcsATCYxxpVnQtb7796WKruu4944xcErYlMhgEZ1QBVDq0zL
	 zodYkXBmR7SrJn39ub1aHGaoK7Dwp3MFr+fsITii3ij1jz/F+Q317cKdFV+l0wCLm0DAX
	 ZJhWpv6dq6DxHT5N/9WTDLhhSPs+NyUq5AfbIs+wn8sETcG7fU68kbdIyTYFzazVnW+TX
	 odlRa3xd4oEi7eF+2+nkJawpP3TtD6a9DJurS4TIP2utW772ggCy/Geg+3inz8a/zhs94
	 qXlEq+eH2b6snkMvBNPcnVUsnRe2na4mT8O2jadRelQO+Tu66f1Z7RbBAC5h1lJ//Xw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rClNR7Zu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798820299;
	bh=WRkNnfx3H2mDLx+HL4cL6zWbTQGL6Huqtxe00GyxsDk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ShjT2ZRJyKsULlVPjdEsaf9TTgu6FWE8BwoQEtnl9MYEjS+mcJCKrGRqSyFHsWJq/
	 oQvp2/4tvVoBp5sClM6e63EIxxFFJdom6u6eeeSSpktliTw3ibrC0OxrGyU/SUlcho
	 aUoxbi4Yfuao06S6OwPnvOU/JeeBpWuSyNEePVvlHx6TWVVuSuQbuRoy7Zj76VUkOZ
	 t6Z+1StzGw8xDu0DgyGrlqd8ByrDKmyYDMIAlxS+Eqrkkiwnp16bD3f4pO+Zq3HoJN
	 QjcRWdtwXvul/HbHM7lTx2n6LjOYrXmTGVjZc40I5oUnYZ806915QJmHdhpEonePQJ
	 f6H1w644WXc2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46E9E808C1;
	Fri,  1 Jan 2027 16:18:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DABED7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:18:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 134C4808C1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:18:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c4hyUKr2UdO7 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:18:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E51978083D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=rClNR7Zu
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E51978083D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:18:15 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f15bc78ad7so3122265f8f.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 08:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798820294; x=1799425094; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F0/8k+a4qcZ0JSX/LRedy6AxjmqwqJXjR89yiniPW/I=;
 b=rClNR7ZusfSq+PVUksAH7399G0A4q0umQ+vOzF7yCwT1k6TS/1q3ACK2VxLlrT7/eV
 TfJw+YTUHot6zUVemAdJRykIdmc3Cx0dAJIcffwEhIemHre0/hQylW/AImj6tI/nIFY2
 usGkSyTX5zj+HbtMDQNQ1muBHiam2HtB00wfDHfy9WqeFZmLYOzgisCB8zSZQYQLQTnr
 ZqSEp1oJC+rUDJ4b5SPiQA78TPqJ8FqxO0Dml28AXLM/YfhrCLlPsXXeKkHn1+XvwGnF
 VdWdjtpuq0DLlzLQFKk8ZLVvYBCdyY2WnvRbXPnQyg3pkcVaOuawWNTqJKmI9VlzrbYV
 gXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798820294; x=1799425094;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F0/8k+a4qcZ0JSX/LRedy6AxjmqwqJXjR89yiniPW/I=;
 b=faqC59zLSj3IEiFM9uugClKeP9ZXDSUx3NNsvIr1eQ+UPWRSYU2ljzfeOiTmVZ+TEF
 TJ6v1BTOOI8mFC6P2HnJ2JyVxF3+bcKal9PYG0pavw7z8RzvWIzfdFAQ5tjBRJ82Cv1x
 CH2Gd2sAA8HrXz0z6BoaiG6j99Efujf6MxIO3bTsJlrHOD1VW7uiF0cQOx9QeuG0twHg
 tbGaKjnfldKpOllwRDwj7xMtPgo/NM0B4JqbxPIY51qMJsBzXfIVsn3wh4uGpOle0338
 C+kch0KYOrlF0+RmWHCWBxx38MTbhuAphdIttw7Zyij5WpQKzr6Hqwzy984Yhigpb0+K
 x+5A==
X-Gm-Message-State: AB4q+uH5hQHHvQL8Y5zRqUM2biI8TG7fWlvzJ0s3hn52gS0CT2qtPXCY
 TQ3+BfSu+0t8CZ22feep1hCSF/tTRxtQChyWvJoCaSZdBssCM/3cohagAKiIow==
X-Gm-Gg: AZFdTZfeaDNGOkLSQ1BDSOU50OvCuWR9vyfzDcnmkW1/C986tRtKMPE6Y8nYj11CZtP
 RVGT1Sim0ZgdRpq031bW6FYrB1UW/maiz7f3FyVOIe8V+hZhKH1X82euJjKSW2tU5atYftAt3um
 n8ZGgYwWGNMMBp53CFFV2W3m2UXbfCgwN4ApzlnmSUDPt+4TmUK15Iux5M389rojf6mdtryAT//
 JqLwQSfNFGMrycghjLBOdZy0ausqPBAcLuWOEh147yIMJWv7Pkt0DTxTyT0XrfCFMBN2JT7Kqpq
 2xvASBlQ5R1UGa5VD56m+V6jq0M2MRWpKYtTHbE4j1l//MkvEp3fpM9vD1x5yi7HAezhB4FE8jD
 Gt0Y78xHVYKtI5Sku5hlnnlvT97mTSU9yE0sfKhntOoN2AEFTaGAMGTr1BupUVX9WqrAQSNVv6x
 +bzqaTgz1TGMrth6yeuhzbr9S0O4RJGuN/Cgq2md7AYrfqnGMvBiSCn9nJtGOEBGSSPrRVcd5W6
 C3nRElb4oLRfQnIdsDHxSzgn74WIDbJNhLOhoLRxcStcGy7L3CODYtXNwdBS+4yHDpzk5dsOuWO
 JrcMeUD7dzgHHc8bukwFVkE+2D2Uk7Mk/ry26ZJSnwF7yM5fPyUy/R/7/3gMaGaeHS3m/BzP1Dp
 qkKyyLtGorN7YxisxCQ==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id
 ffacd0b85a97d-4effb79715emr49473979f8f.4.1798820293453; 
 Fri, 01 Jan 2027 08:18:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm59220911f8f.11.2027.01.01.08.18.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 08:18:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Cherniaev Andrei <dungeonlords789@naver.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Adam Duskett <adam.duskett@amarulasolutions.com>
Date: Fri,  1 Jan 2027 17:18:11 +0100
Message-ID: <20270101161811.2566517-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101132504.1529335-1-dungeonlords789@naver.com>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
 <20270101132504.1529335-1-dungeonlords789@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] board/mender: switch to edk2 from
 buildroot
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/01/27 14:25, Cherniaev Andrei wrote:
> The readme.txt asks the user to find an OVMF firmware to run the image in  QEMU. Build it with Buildroot instead, as qemu_x86_64_efi_defconfig  does.
> ---
> Tested on the host machine
[...]
> Signed-off-by: Cherniaev Andrei <dungeonlords789@naver.com>

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Thanks for the v2, it works fine here and the changes look good to me.

Only the format needs a small fix:

- The Signed-off-by is below the first ---, so git am drops it. Could
  you move it above?
- Could you also wrap the commit message at 72 columns? There are two
  double spaces in it too.
- A short list of changes below the --- would help the reviewers.

Something like this:

  board/mender: switch to edk2 from buildroot

  The readme.txt asks the user to find an OVMF firmware to run the image
  in QEMU. Build it with Buildroot instead, as qemu_x86_64_efi_defconfig
  does.

  Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
  Signed-off-by: Cherniaev Andrei <dungeonlords789@naver.com>
  ---
  Changes v2 -> v3:
    - move the Signed-off-by above the ---
    - wrap the commit message

  Changes v1 -> v2:
    - explain the change in the commit message
    - simplify the note about OVMF.fd in the readme

The test log is fine below the ---, but you can also leave it out.

Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20270101132504.1529335-1-dungeonlords789@naver.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
