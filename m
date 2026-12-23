Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8821606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F3dMcJG6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DVZA/0eO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9276140C82;
	Wed, 23 Dec 2026 22:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QPPQqHzDEjlg; Wed, 23 Dec 2026 22:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A2FB740C56
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066753;
	b=NVMHb0k8LsqF6jk0J7l/32qWwhAw0vtbcG7F2AruT44j1znQ6YGI9OHyumQjMDNmGRWh
	 Dla3OGS+oYE0TLZhpwG6eMt/+q8k5vhHvjbHc6PEjeMMU8Dqkg7lXtUKDN3cLpXGTOu+Z
	 2XnoS5dlWO8Tu2/umwLtMSTAjFtmtkniWRLty1j9XIiR00M9ahLEaLUjssk5a4rBRePx5
	 By4MLWaeNomeE85ooaQVXzceGBxjy1p0JcN8/ArczZRUUka0q4QsbSJacE6eHjrPv8jBT
	 2MmZZ6XgHSZ21e3EphdfAy9ZTum18UokSEJUbbnKfgcJ5dhYLi04YVy0WsWv20PA0QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KWem+N5KPWBgO3NRDqo5q/TN3DVLDqMj7gI9AlQOqGU=;
	b=b6u5DlbZwsWM5EkPVBVAEbX8Y/8fdQFbOMPa09bO0dQt6VNyV8Yp/KxHOcSSQqiEEw8R
	 uU4hgrIjGeR0wzvMUH5hPIKk6EILJ8V2wpFUu0YVpE8/gcHuTGy/uIZYqqzASrL7Dvxbx
	 cF+KJk4eNFR5yqnvQE5ylJTNiKn5jmoG6SglXLsFiFBBA46C0v2N2QhdCLFb0b678gpv7
	 56i2iv18ldVIFh6WLs/VvmnXhvwm8PnxCktAgFAdjtjnjKgItHIT9xqup7vP61KIBIzMo
	 j7WdUSSApd9yneRJTwmtyFz9sPEZ3W7dm1hFnQGUSnWOrTLYPi+I0Dspw6Rg5zVw3CQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="DVZA/0eO";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066753;
	bh=KWem+N5KPWBgO3NRDqo5q/TN3DVLDqMj7gI9AlQOqGU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F3dMcJG6XTZu89WgsTXdNnjktvFjoFLVk0oIRSmPG9hMcx/wH9w6+LRKjwX7xm3sz
	 /7p3EiV39oPcHwyY4RfcZPBDP5UVFA9/0SQJj3ULrz6U/g4O53gJ7H8uecjfcWcHBU
	 qFDk4T+9sQRmPJhPqJ3hK1rl1nPQLNOEnWgI+67yfsgZWUv0X5bPqSURl5rYBS5JZQ
	 w8O9UTUp8hxPCsfkg06NaeN+8Vk3NZekOAYA40C7ExxFJFOM2HTo2e39xQfx0fL3k1
	 WSMJnddASLS0Y0zXIoXN9BmXleyVDHaqcEoOetPpvUG01DAiZstNLxgx6iiBOajbdr
	 lB0nwSbUPJEdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2FB740C56;
	Wed, 23 Dec 2026 22:59:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6D3F6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D91B4404F4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z0e-M_zW32tz for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EC74E4013E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=DVZA/0eO
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EC74E4013E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIXxSi0TFSE1gVIYxPwmb; Wed, 23 Dec 2026 23:59:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066746; bh=oLBCOfOdTIuwgDkxmHhlr1T6+W/2GNA4BdwvQAnF0H4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=DVZA/0eOB3NKdqTf2KiWlJlw/kqPMiVKD5RNeayHdr5yAqhQdrYDtzZZMWMiWVxIo
 vOk5E/ZAri3xiUIsT2Ti5pOnV+9sNf0VyrpBqpDauXe7qtsUlG30E/OqGcMgFk8w18
 63/TxV5tIMX4r80ynmIRgOunCqx53d9CnfCDSPon4mE/l6TQEEnrBCBNiy3S/UIfiV
 3BKpuGc2VKw41tf52jq5EThziecW/tP6+8MMQNYwBKipwqa40qHPS/nq48gxDIw/Nf
 +rYM7YYAIdE5SDYKDpmaqpK20UO6DvYhCoN3K4KJ43Y15hleVAQSfddo44Xpk4YhbI
 IKA2mZb1BY3Sw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250528-fix_license_toolchain-v1-2-34295630709b@bootlin.com>
References: <20250528-fix_license_toolchain-v1-0-34295630709b@bootlin.com>
 <20250528-fix_license_toolchain-v1-2-34295630709b@bootlin.com>
Message-ID: <179806674661.962175.16751676633550735820@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEQF6vIcZiNdEaTWEH4n7jGiUjYNHWLSUfsHCNdtXygy+lmXDqlNlwiaMfPKbkxk/4x9kwYrgfVxhg2VLyT0zz1ZYtPEs0lMOcClTye6LJUpkL747q2q
 x36YwfBqzpsoJ8Ah8igPg/wm6tqTQ0M4PPN8RiQqjKeDDRgsIGQsRfAupRpZgCJupLKfJVoY5zgx17KkXEQknsPIRSdXm/czdHRT9b/VUxeEn2RSwiatykI4
 nH8+CYkACMi3rbCtWHFayU5ut/3dL+4YG8ZCWRVb6sA=
Subject: Re: [Buildroot] [PATCH 2/5] toolchain-external-bootlin: Add support
 for license file description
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

Hi Kory,

> +        self.manifest_sha256 = hashlib.sha256(requests.get(self.manifest_hash_url).content).hexdigest()

Please check the HTTP status before hashing the response. A missing
summary would otherwise produce a plausible SHA-256 for the error page
and the failure would only show up later in legal-info.

> +TOOLCHAIN_EXTERNAL_BOOTLIN_LICENSE_FILES = aarch64--glibc--bleeding-edge-2024.05-1.csv

The generated files still refer to the 2024.05 toolchains. Please
regenerate against the current set. I adapted the generated entries
locally for an ARMv7 EABIhf glibc 2026.08-1 test, using the extracted
summary.csv as the hash reference. With 1/5 applied,
toolchain-external-bootlin-legal-info passed. This checks the copy and
collection steps only.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
