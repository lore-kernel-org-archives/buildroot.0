Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE69606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZoeJTQi+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TJTeA42c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99C8440B48;
	Wed, 23 Dec 2026 11:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LSpSwxh4tBU0; Wed, 23 Dec 2026 11:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C953E40B2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024184;
	b=On4Aoh3A8oAjjDCXZy/Y+laR5LCsnUJ3unBfj9Mcn5xU2v6zds/VBvlXWWvaTWIyZ64A
	 BTMFtq+FRQWRRHHyKND17TZgXnjiGKe60J+rvlaINCMsYEEhktVBZun4dpHFt3aeHwrJi
	 WtBk9Lfszrx0InCaXXkzlcaxf1rpN12A7AdfzOccQkPdUnJdXT1NBcY0CAK7oiLjUI3sf
	 3Cf93pKs2jSG1t0puZ0njRJQE0xheW4WJClGzq50EaCfFQhls+/6Z/CFqQyJAwhhMbwcQ
	 qAhe+PmMBeU1Y7ZF4Yuvx3sSTbYpqpuzlg2ZFFoaEjV+n61rndBN0RHtexIzEnQ0VVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024184;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4eYoZBnSDI850AYLvWDi46GmrwRDydX8tq5hBeZf/FA=;
	b=kgT5ogo2CTuWxMcVpjOUgvi5rKnUpQBLrax8f2Tge/oueDTZRggDTQFeK8EahlvoOpYC
	 WJcmRiiBdKLyqL/C4WdDsEkEnOAfoqs5GDRgLRtDTUgkc94Fp3YOOqJRFdVo7CMf7vSPM
	 74yxVw6CxIW6M4GOV1uZtxBj7OuDdVLGVbe8oblXJDJLV9SQRvSCZ/1wp397xu5V1KAnB
	 9G8yOMK/DpYeXSXR7DzIKoeiZLhXt9DerQOII160WNPuIMH8OAN7GN+0s3Z9EltxRsW2B
	 MtFGD6q77xfNgNeLgAFyxNFNAopHDYbgx/ihgQnVkbTY3/88UAvfKB04eQg53ZMXy3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024184;
	bh=4eYoZBnSDI850AYLvWDi46GmrwRDydX8tq5hBeZf/FA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZoeJTQi+Vpfvx9i9MQPVdGnZyYyYJTbhySl9BGHnD1ogrXnkPVdHuKtGpMFpJGnQW
	 emhACloCR0W/lJsBy70KnBIvY6bXBRj1Vjn210U0VT4GRDR1MCPscj1QbGGCTkVDC4
	 qBVIYGXD4T6Gsa7NPRgPKPmG930yrSop75iqjE0ja2VEjGbMfj/uMO275j86wkvZPu
	 sXx8X9nalg/jzqBM87uiW3wwI3rwmdcVl+XCexaVjEGVdqpPS0WCOd/8IgQRp/Ee5m
	 uF6qilm0ia7ED8zcWivJktR7zoSH/oSPaTzKbswaLVRP+PO4trU0qqnJn4cBdLFVDp
	 opiKA9/F18Gmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C953E40B2D;
	Wed, 23 Dec 2026 11:09:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CFC475
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 82D2380EBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u5N4o8aoO4V2 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7471580AF1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=TJTeA42c
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7471580AF1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:37 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKDvx6FWu6VShgKDvxiLo9; Wed, 23 Dec 2026 12:09:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024175; bh=3qnyARvt8heLAmbuvbNQ4iKbmVlCEm5hJcDGBaP3qx8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=TJTeA42cA3YCrDiktdu18964yiqHoZbAjvDo0kk5C8zUASBiFVuVmznkt3O2IRvya
 zRopw1biULTBr8husunTF70O85OCjVjyx6gzEMbg8rvs0iVOVn1YIk6tbxq+Ht1XG9
 N5LhIYW2dmIX0ZCWhM0Y+msjBAGqAU09zLirpYYVQDMDjlV94p2cqHH/1ZeTeZ9o0+
 g4gCeyukV4i+nyTsPj5dbZI1V90yp+lzD5YwcQuVx3fTrdsQdSugDyxdrepZ0oza1f
 7IT2Z2OSLOHsd2895FwBx55NuZkoZlsHq7zCpb/lHw6I9yNQPeAf5IPVlm2uEP0tnp
 lrUIx7uCg+Faw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Christopher Obbard <obbardc@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 efibootguard-dev@googlegroups.com,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 12:09:34 +0100
Message-ID: <20261223110935.1742987-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618-wip-obbardc-boot-efibootguard-initial-pkg-v4-2-65fa5eb2acf4@gmail.com>
References: <20260618-wip-obbardc-boot-efibootguard-initial-pkg-v4-0-65fa5eb2acf4@gmail.com>
 <20260618-wip-obbardc-boot-efibootguard-initial-pkg-v4-2-65fa5eb2acf4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGsiSd5hzBh/LQ6C5Xb5A4EG4CPbP/SrEmxDnXGL8NsR8eOtuhCoIDGyv1nGkyDP70nhRfMPnCVFXwI+ZQXee185NcMP5OOFONoPgcw19dPk5Klk45nc
 h8pCR9lccLwMrUblIuTWpoV74wdIykPOy5Fm0znzB1kMY528cAVJuNs5PxBsNQS6PG9m5lteoEy7HKHCPJoD2aUdah6poCdItOlttmRMP5HjRCMwsXe8MpNA
 XxEh5cEbbZAdI0oIFvc+5EwHori5qi5BI0OPAjqVS2JEPqhwvw5BdbG6M3lRi9husIDRLQuBZnMOdY5C/MZKiJqBKh1mwczyYQiE5UK+bEN2gShaK2fO3Z3v
 NJcEtiydE7ohU36a0YqjEyVEm/n6Yw==
Subject: Re: [Buildroot] [PATCH v4 2/3] package/osslsigncode: add host
 package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christopher,

> +	-DBASH_COMPLETION_USER_DIR=$(HOST_DIR)/share/bash-completion/completions

I built host-osslsigncode 2.13 and the executable installs correctly.
The completion script ends up under
share/bash-completion/completions/bash-completion/completions/osslsigncode.bash
though. Upstream appends bash-completion/completions itself. Could you
pass just $(HOST_DIR)/share here?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
