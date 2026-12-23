Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F74E606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qG/6r9UX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UdZRjiQ4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D488740B46;
	Wed, 23 Dec 2026 08:55:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RCxhjNl-F6_D; Wed, 23 Dec 2026 08:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E746040B02
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016114;
	b=gGiFpbzPEqoe2As/tBV3NtOUiOYaQvXLtC5b7VM3v1UrBv4Kz+76/RtXh70fQVmp3O+p
	 neET30wHRuV7pPaTzwU59Ct0ZEuiJy+WBWvhLPbipMfNW4NfOCSuWSvFvhI/nlQdnZqAZ
	 OTWDC582vTpVdev0kRa5oQRdMhhgvL2OmqZuh7szsW82EE6ZfBM2qblIDsxFN75e4M6AH
	 BngNgcOF5tJ1YsOco/j4He9uKPo74olnCFly6gFpdHsiPUNWty6icS6zZ4Vg7drKHrc+0
	 y0c2COHX6gD0kMwNukw9iVnVTc157Y6qjIpROTUnGAoH4nepDLd+cdWOAW7YtzDkFZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6tT6SVuy7OuU8GWhJFlJO63gVIJ/9JaG9x+QgCPYL88=;
	b=pJkFvrc1O48JnBKoCBK353dVAIUA1dI2wnILThGbQs0r+OhhPidxz9YBnQca0ab0MR/k
	 GRy2/99e1K567WXOljcsaB3R45ZkeaFJ2c4slOqCSBzifUzJ87QMxrIvc+DalJ3xvLGJf
	 par+Ny4mc143a/hY1mYCQBDCekcRSyq7TPy/G68fkU5XKazgaqMaydIq3Fof5JIoAZe46
	 r6N1C9JGEUC3VojRzE4mDHrjLVjjslo03ltRrRh3ieUV387+NR1DkQvyvfRB9x4lHuJnw
	 CI19+E/Vl12rmTGAbdv6Djjn3+PJQtRksanwsoLdr2wbM5RsmAYPIbrheac+n+YPJeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UdZRjiQ4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016114;
	bh=6tT6SVuy7OuU8GWhJFlJO63gVIJ/9JaG9x+QgCPYL88=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qG/6r9UXeZwlgTLs6ZhaYtYy72ho0fVT+sQaYH1wVQRQYP7rLfQbtWVWRMb0nrNk1
	 WAkrL2lBKKSpQ5H6bVK55xhJQz75FzNbD02Rmsgc3ugiWStH2WYwbat5HK/71ZHFPD
	 mb108BBlQrw7JA3FxRfFtEy7VH/PXfulmd+5K4BXx+e93NkCeNFXzrPUq4Q95hUUZR
	 zUh56JqejxaMS53TEWjMeTAyklgh6gLULVzd3T8Er8Tb+idkQNRLQk2ka3hr7ab8hP
	 +UGTlFzT3JpiO7bF6syUWzhexxuosePktZNEtXVmSBM+NHUw/qlU8q7tZhWBvXNM2y
	 LFS+jaPCQrt+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E746040B02;
	Wed, 23 Dec 2026 08:55:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A0452345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B10C40B22
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bzb-y7QnXrus for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5254540AD3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UdZRjiQ4
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5254540AD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7lx4WWk6VShgI7mxh83o; Wed, 23 Dec 2026 09:55:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016106; bh=oIa9U2R/5bn6sJkaIfuCi+lbxUnd2VflHAS63HSfWrs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UdZRjiQ4OpkU0qRnICYaKt4HRo8NzOQFhP96FowR+1/bd1wZaLSJGnF2gURcEkJDN
 xW9fUMaSXYYjd/Iwp4Uv4qXtjIXDul2HvpSmNtvTxwc7HuloS2MY7fngj8FXCQLWvc
 Fp+vzELfuDpnsT4UW03+7w2NPBz8L6cuszs5nARPWQUBKisN0z73++tIz0fE5pgAAK
 xi1CG0HSNjgsNtkYXmCuaSFuwN93NMtvdN9lKHIMm7BEuEI3swenJ2lfLtP/kpgfd0
 FnAR7JxvDxBlL3km/G08TQu9SzcFoYyVUJDnC1PQdvjYIvo7SIo1i/+BlepcH7g3ol
 KVCDmk70B3+8A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:05 +0100
Message-ID: <179801602206.3730859.3547490724044240528@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260528165838.14156-1-chakrabortyshubham66@gmail.com>
References: <20260528165838.14156-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK3LcqtBGVlzbCAyK+7/zN6EMrUmJbs07tWt2wYuYb9uEMZXHnFb/sJ1QVf5n5bOLIrVnSASCPwVh6bzUhGoKYiI3YzbFZE4O1zrqGQWhH7uysUsOeT9
 Wxt97+jryP2WIdpKolRr4wRvz7nsyVtoL5TJK9ARX5M1IR2iYXQhtmz6dO+4abHEHr3yxIc0SUQM3vehkKmHKzFRp2461SGj22x0/tf7q5GVkTq4K/pC7FqN
 A9eAn6pmYPqzid0Ku+481P867CRNj91zm2DhmsMKaTQ=
Subject: Re: [Buildroot] [PATCH] package/libapparmor: bump version to 5.0.0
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,TRACKER_ID,USER_AGENT_GIT
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +sha256  37494c3640baeca9301879baa6f741272c57ac121ec1fc3bc42b4a27f5bb93be  apparmor-v5.0.0.tar.gz

Master is on 4.1.8 and both apparmor and libapparmor fetch .tar.bz2
archives. The .tar.gz entry here would leave the requested archive
without a matching hash. I downloaded the 5.0.0 .tar.bz2 from the
current GitLab archive URL and got the following SHA-256.

27d93df76ae20d9ffd467dc3604a0d7a50fea15d0aed1170b918c9e959208d68

The three existing license file hashes still match. Please rebase both
hash files and update the subject to mention both packages.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
